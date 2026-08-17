"""Tool capable of converting a C header into a HolyCow header"""

import os
import attrs
import re
import sys
from clang import cindex as ci

# Variable definition
@attrs.define
class Var:
    name : str
    type : ci.Type

# Function definition
@attrs.define
class Function:
    args : list[Var]
    type : ci.Type

# Object (struct / union) definition
@attrs.define
class ObjDef:
    type : str
    fields : list[Var]

hc_int_types : dict[tuple[int, bool], str] = {
    (1, True): "int8", (1, False): "uint8",
    (2, True): "int16", (2, False): "uint16",
    (4, True): "int32", (4, False): "uint32",
    (8, True): "int64", (8, False): "uint64"
}

class Header:
    def __init__(self, path : str):
        self.__path : str = os.path.abspath(path)

        self.__functions : dict[str, Function] = {}
        self.__types : dict[str, ObjDef] = {}
        self.__typedefs : dict[str, ci.Type] = {}
        self.__globals : list[str, ci.Type] = {}
        self.__macros : dict[str, str] = {}

        self.__index : ci.Index = ci.Index.create()
        self.__tu : ci.TranslationUnit = self.__index.parse(path, args=["-x", "c"], options=ci.TranslationUnit.PARSE_DETAILED_PROCESSING_RECORD)

        self.__traverse(self.__tu.cursor)

    def __traverse(self, node : ci.Cursor):
        if node.kind == ci.CursorKind.STRUCT_DECL or node.kind == ci.CursorKind.UNION_DECL:
            obj_type : ObjDef = ObjDef("struct" if node.kind == ci.CursorKind.STRUCT_DECL else "union", [])
            for field in node.get_children():
                field : ci.Cursor
                field_type : ci.Type = field.type
                obj_type.fields.append(Var(field.spelling, field_type))
            self.__types[node.spelling] = obj_type
            return

        elif node.location.file is None or \
           not os.path.samefile(str(node.location.file), self.__path):
            pass

        elif node.kind == ci.CursorKind.VAR_DECL:
            var_type : ci.Type = node.type
            self.__globals[node.spelling] = var_type

        elif node.kind == ci.CursorKind.FUNCTION_DECL:
            func_type : ci.Type = node.result_type
            func : Function = Function([], func_type)
            args = node.get_arguments()
            for arg in args:
                arg : ci.Cursor
                arg_type : ci.Type = arg.type
                func.args.append(Var(arg.spelling, arg_type))
            if node.type.is_function_variadic():
                func.args.append(Var("...", None))
            self.__functions[node.spelling] = func

        elif node.kind == ci.CursorKind.TYPEDEF_DECL:
            t : ci.Type = node.underlying_typedef_type
            if t.kind == ci.TypeKind.ELABORATED or \
               t.kind == ci.TypeKind.RECORD:
                   self.__typedefs[node.spelling] = t

        elif node.kind == ci.CursorKind.MACRO_DEFINITION:
            if node.spelling.endswith("_H"): return
            self.__macros[node.spelling] = " ".join([x.spelling for x in node.get_tokens()][1:])
        
        for child in node.get_children():
            self.__traverse(child)
    
    @property
    def functions(self) -> dict[str, Function]:
        return self.__functions

    @property
    def typedefs(self) -> dict[str, ci.Type]:
        return self.__typedefs
    
    @property
    def types(self) -> dict[str, ObjDef]:
        return self.__types
    
    @property
    def globals(self) -> dict[str, ci.Type]:
        return self.__globals
    
    @property
    def macros(self) -> dict[str, str]:
        return self.__macros

c_int_types = {
    ci.TypeKind.CHAR_U : False,
    ci.TypeKind.UCHAR : False,
    ci.TypeKind.CHAR16 : True,
    ci.TypeKind.CHAR32 : True,
    ci.TypeKind.USHORT : False,
    ci.TypeKind.UINT : False,
    ci.TypeKind.ULONG : False,
    ci.TypeKind.ULONGLONG : False,
    ci.TypeKind.UINT128 : False,
    ci.TypeKind.CHAR_S : True,
    ci.TypeKind.SCHAR : True,
    ci.TypeKind.WCHAR : True,
    ci.TypeKind.SHORT : True,
    ci.TypeKind.INT : True,
    ci.TypeKind.LONG : True,
    ci.TypeKind.LONGLONG : True,
    ci.TypeKind.INT128 : True,
}

banned_types : set[str] = set()
def convert_type(type : ci.Type, arr_to_ptr : bool = False) -> tuple[str, int | None]:
    global banned_types

    if type is None:
        return "", None

    if type.kind == ci.TypeKind.FUNCTIONPROTO or \
       type.kind == ci.TypeKind.FUNCTIONNOPROTO:
        raise Exception("Cannot convert function type")
    
    type = type.get_canonical()

    if type.kind == ci.TypeKind.VOID:
        return "void", None
    elif type.kind == ci.TypeKind.BOOL:
        return "bool", None
    elif type.kind == ci.TypeKind.CHAR_S or \
         type.kind == ci.TypeKind.SCHAR or \
         type.kind == ci.TypeKind.CHAR_U or\
         type.kind == ci.TypeKind.UCHAR:
        return "char", None
    elif type.kind == ci.TypeKind.FLOAT:
        return "float", None
    elif type.kind == ci.TypeKind.DOUBLE or type.kind == ci.TypeKind.LONGDOUBLE:
        return "double", None
    elif type.kind == ci.TypeKind.POINTER:
        return convert_type(type.get_pointee(), True)[0] + "*", None
    elif type.kind == ci.TypeKind.CONSTANTARRAY or \
         type.kind == ci.TypeKind.INCOMPLETEARRAY or \
         type.kind == ci.TypeKind.VARIABLEARRAY or \
         type.kind == ci.TypeKind.DEPENDENTSIZEDARRAY:
        if arr_to_ptr:
            return convert_type(type.get_array_element_type(), True)[0] + "*", None
        try:
            array_size = type.element_count
        except:
            array_size = 1
        return convert_type(type.get_array_element_type())[0], array_size
    elif type.kind in c_int_types:
        return hc_int_types[(type.get_size(), c_int_types[type.kind])], None
    elif type.kind == ci.TypeKind.RECORD or type.kind == ci.TypeKind.ELABORATED:
        name : str = type.spelling.split(" ")[-1]
        if "/" in name or name in banned_types:
            raise Exception(f"Type {name} is not compatible with HolyCow")
        return name, None
    raise Exception(f"Could not find equivalent type for {type.spelling}. {type.kind=}")

def array_suffix(array_size : int | None) -> str:
    if array_size is None: return ""
    return f"[{array_size}]"

def convert_global(name : str, type : ci.Type) -> str:
    global_type, arr_sz = convert_type(type)
    return f"extern {global_type} {name}{array_suffix(arr_sz)};\n"

def convert_function(name : str, func : Function) -> str:
    text : str = f"@cfunc {convert_type(func.type, True)[0]} {name}("
    text += ", ".join([f"{convert_type(x.type, True)[0]} " + (x.name if x.name else "_")  for x in func.args])
    return text + ");\n"

def convert_obj(name : str, obj : ObjDef) -> str:
    text : str = f"{obj.type} {name}"
    if obj.fields:
        text += "{\n"
        for field in obj.fields:
            field_type, arr_sz = convert_type(field.type)
            text += f"\t{field_type} {field.name}{array_suffix(arr_sz)};\n"
        text += "}"
    return text + "\n\n"

def convert_typedef(name : str, type : ci.Type) -> str:
    return f"#define {name} {convert_type(type, True)[0]}\n"

def convert_macro(name : str, value : str) -> str:
    value = re.sub(r"^\s*0([0-7]+)\s*$", r"0o\1", value)
    value = re.sub(r"((?:0x|0b)?\d+)[lL]+", r"\1", value)
    if value == "" or value.isspace(): return ""
    return f"#define {name} {value}\n"

def convert_header(header : Header) -> str:
    global banned_types
    text : str = ""

    banned_types = set()

    for name, obj in header.types.items():
        try: text += convert_obj(name, obj)
        except Exception as e:
            banned_types.add(name)
            print(f"failed converting type `{obj.type} {name}` : {e}")
    text += "\n"

    #for name, type in header.typedefs.items():
    #    try: text += convert_typedef(name, type)
    #    except Exception as e: print(f"failed converting typedef `{name} = {type.spelling}` : {e}")

    for name, value in header.macros.items():
        try: text += convert_macro(name, value)
        except Exception as e: print(f"failed converting macro `{name} = {value}` : {e}") 
    text += "\n"
    
    for name, type in header.globals.items():
        try: text += convert_global(name, type)
        except Exception as e: print(f"failed converting global `{type.spelling} {name}` : {e}") 
    text += "\n"
    
    for name, func in header.functions.items():
        try: text += convert_function(name, func)
        except Exception as e: print(f"failed converting function `{func.type.spelling} {name}(...)` : {e}") 

    return text

def print_usage():
    print("Usage: python header_converter.py [-o output_dir] headers...")

if __name__ == "__main__":
    output_dir : str = ""

    if len(sys.argv) < 2:
        print_usage()
        exit(1)

    for arg in sys.argv[1:]:
        if arg == "-h" or arg == "--help":
            print_usage()
            exit(0)

        if output_dir == "-o":
            output_dir = arg
        
        elif arg.startswith("-o"):
            output_dir = arg[2:] if arg != "-o" else "-o"
        
        else:
            file : str = os.path.basename(arg).split(".")[0] + ".hcw"
            with open(os.path.join(output_dir, file), "w") as f:
                h = Header(arg)
                f.write(convert_header(h))
