import re

keywords = [
    "if",
    "else",
    "for",
    "while",
    "fn",
    "struct",
    "import",
]
types = [
    "i64",
    "i32",
    "i16",
    "i8",
    "u64",
    "u32",
    "u16",
    "u8",
    "f64",
    "f32",
    "f16",
    "f8",
    "char",
]
binaryOps = [
    "+",
    "-",
    "*",
    "/",
    
    "=",
    "+=",
    "-=",
    "*=",
    "/=",

    "==",
    "!=",
    ">=",
    "<=",
    ">",
    "<",
]
unaryOps = [
    "++",
    "--",
]
class compiler:
    def __init__(self):
        self.structNames = []
        self.funcNames = []
        self.globalVars = []

    def findStructs(self,code): # code given as tokens
        for i in len(code):
            if code[i] == "struct":
                newname = code[i+1]
                if newname in keywords:
                    return "error occured"
                if set(binaryOps).intersection(set(newname)) is False:
                    return "error occured"
                if set(unaryOps).intersection(set(newname)) is False:
                    return "error occured"
                self.structNames.append(newname)

    def compileBlock(self,code): # compiles code block between { and }. tokenised
        variables = []
        for i in len(code):
            if code[i] in types:
                newVar = code[i+1]
                if newVar in self.structNames:
                    return "error"
                if newVar in self.funcNames:
                    return "error"
                if newVar in self.globalVars:
                    return "error"
                if newVar in types:
                    return "error"
                if newVar in keywords:
                    return "error"
                if code[i+2] == ";":
                    pass
                

def removeComments(code):
    return re.sub(r"//.*|/\*[\s\S]*?\*/", "", code)

with open("lang","r") as f:
    code = removeComments(f.read())
    code = code.replace("\n"," ")
    code = code.replace(";"," ;")
    code = re.sub(r"\s{2,}"," ",code)
    code = code.split(" ")
    for token in code:
        if token == "" or token == " ":
            code.remove(token)
    print(code)