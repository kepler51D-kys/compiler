import std.stdio;
import std.file;
import std.regex;
import std.algorithm;
import std.array;
import std.string;

enum Type
{
    i64,
    i32,
    i16,
    i8,
    u64,
    u32,
    u16,
    u8,
    void_
}

immutable accessStrings = [
    "public", "private"
];

immutable dict = [
    "i64": Type.i64, "i32": Type.i32, "i16": Type.i16, "i8": Type.i8,
    "u64": Type.u64, "u32": Type.u32, "u16": Type.u16, "u8": Type.u8,
    "void": Type.void_
];

immutable typeStrings = [
    "i64", "i32", "i16", "i8",
    "u64", "u32", "u16", "u8", "void"
];

struct Variable
{
    string name;
    Type type;
    bool constant;
}

struct Function
{
    string name;
    Type ret;
    Variable[] params;
    string[] tokens;
}

struct Structure
{
    string name;
    Variable[] publicAttr;
    Variable[] privateAttr;
    Function[] publicMethod;
    Function[] privateMethod;
}

bool varnameIsValid(string name)
{
    return !typeStrings.canFind(name) &&
        !accessStrings.canFind(name) &&
        !isNumeric(name[0 .. 1]);
}

void main()
{
    string contents = cast(string) read("lang.gamble");
    contents = replaceAll(contents, ctRegex!(r"\s+"), " ");
    contents = replaceAll(contents, ctRegex!(r";"), " ; ");
    contents = replaceAll(contents, ctRegex!(r"\("), " ( ");
    contents = replaceAll(contents, ctRegex!(r"\)"), " ) ");
    contents = replaceAll(contents, ctRegex!(r"\{"), " { ");
    contents = replaceAll(contents, ctRegex!(r"\}"), " } ");
    contents = replaceAll(contents, ctRegex!(r"//.*|/\*[\s\S]*?\*/"), "");

    string[] tokens = split(contents, ctRegex!(r" "))
        .map!(t => t.strip())
        .filter!(t => t.length > 0)
        .array;
    // for (int i = 0; i < tokens.length; i++)
    // {
    //     writeln(tokens[i] ~ " ");
    // }

    Structure[] structures;
    for (int i = 0; i < tokens.length; i++)
    {
        string currentToken = tokens[i];
        if (currentToken == "struct")
        {
            Structure newstruct;
            // open bracket is tokens[i+2]
            if (varnameIsValid(tokens[i + 1]))
            {
                newstruct.name = tokens[i + 1];

                for (; tokens[i] != "}" && i < tokens.length; i++)
                {
                    if (tokens[i] == "public" || tokens[i] == "private")
                    {
                        string type = tokens[i + 1];
                        string name = tokens[i + 2];
                        if (tokens[i + 3] == "(")
                        {
                            // get parameters
                            // add body
                            for (; tokens[i] != "}"; i++)
                            {
                            }
                        }
                        else if (tokens[i + 3] == ";")
                        {
                            Variable newvar;
                            newvar.name = name;
                            newvar.type = dict[type];
                            if (tokens[i] == "public")
                            {
                                newstruct.publicAttr ~= newvar;
                            }
                            else if (tokens[i] == "private")
                            {
                                newstruct.privateAttr ~= newvar;
                            }
                        }
                        // else if (tokens[i + 3] == "=")
                        // {
                        //     // compile expression, making sure it only contains constants
                        // }
                    }
                }
            }
            structures ~= newstruct;
        }
    }
    for (int i = 0; i < structures.length; i++)
    {
        writeln(structures[i].name);
        for (int j = 0; j < structures[i].publicAttr.length; j++)
        {
            writeln(structures[i].publicAttr[j].name);
        }
        for (int j = 0; j < structures[i].privateAttr.length; j++)
        {
            writeln(structures[i].privateAttr[j].name);
        }
        for (int j = 0; j < structures[i].publicMethod.length; j++)
        {
            writeln(structures[i].publicMethod[j].name);
        }
        for (int j = 0; j < structures[i].privateMethod.length; j++)
        {
            writeln(structures[i].privateMethod[j].name);
        }
    }
}
