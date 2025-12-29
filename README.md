# MyDsl - Infrastructure DSL

A Domain-Specific Language (DSL) for modeling cloud infrastructure components using Eclipse Xtext.

## 📋 Overview

MyDsl is an Xtext-based DSL that allows you to define infrastructure configurations including networks, servers, and storage in a simple, declarative syntax. The DSL validates your infrastructure model and generates JSON configuration files that can be used for deployment automation.

## 🎯 Project Structure

This is an Eclipse Xtext project organized into multiple plugins:

- **org.xtext.infra.mydsl** - Core DSL plugin (grammar, generator, validation)
- **org.xtext.infra.mydsl.ide** - IDE integration (language server protocol)
- **org.xtext.infra.mydsl.tests** - Unit tests
- **org.xtext.infra.mydsl.ui** - Eclipse UI integration
- **org.xtext.infra.mydsl.ui.tests** - UI tests

## 📝 Grammar

The DSL grammar is defined in `MyDsl.xtext` and supports the following constructs:

### Infrastructure Model
```
Infrastructure:
    'Infrastructure' name=ID '{'
        'region' region=STRING
        (elements+=Element)*
    '}';
```

### Network Definition
```
Network name {
    cidr "10.0.0.0/16"
}
```

### Server Definition
```
Server name {
    cpu 4
    ram 16
    in networkReference
}
```

### Storage Definition
```
Storage name {
    sizeGB 500
}
```

### Example Usage

```mydsl
Infrastructure MyInfra {
    region "us-east-1"
    
    Network vpc1 {
        cidr "10.0.0.0/16"
    }
    
    Server webServer {
        cpu 4
        ram 16
        in vpc1
    }
    
    Storage dataStore {
        sizeGB 1000
    }
}
```

## 🏗️ Metamodel

The EMF metamodel is automatically generated in `model/generated/MyDsl.ecore` with the following structure:

### Class Hierarchy
```
Infrastructure
  ├── name: EString
  ├── region: EString
  └── elements: Element[0..*]

Element (abstract)
  └── name: EString

Reseau extends Element
  └── cidr: EString

Serveur extends Element
  ├── cpu: EInt
  ├── ram: EInt
  └── inNetwork: Reseau (cross-reference)

Stockage extends Element
  └── sizeGB: EInt
```

**Key Features:**
- **Inheritance**: All infrastructure elements inherit from the `Element` base class
- **Composition**: Infrastructure contains multiple elements
- **Cross-references**: Servers reference Networks through `inNetwork` relationship
- **Type safety**: Numeric values (cpu, ram, sizeGB) are strongly typed as EInt

## ✅ Validation Rules

Custom validation rules are implemented in `MyDslValidator.java`:

### 1. RAM Validation (Error)
- **Rule**: Server RAM must be greater than 0 GB
- **Severity**: Error
- **Message**: "La RAM doit être supérieure à 0 Go"

### 2. CIDR Validation (Warning)
- **Rule**: Network CIDR should not be empty
- **Severity**: Warning
- **Message**: "Un réseau sans CIDR pourrait ne pas fonctionner"

These validations run automatically in the editor and prevent invalid infrastructure definitions.

## 🔧 Generator

The generator (`MyDslGenerator.xtend`) transforms your DSL model into JSON format:

### Input (.mydsl file)
```mydsl
Infrastructure MyCloud {
    region "eu-west-1"
    
    Network mainVpc {
        cidr "10.0.0.0/16"
    }
    
    Server appServer {
        cpu 8
        ram 32
        in mainVpc
    }
    
    Storage dbStorage {
        sizeGB 2000
    }
}
```

### Output (MyCloud.json)
```json
{
  "infrastructure": "MyCloud",
  "region": "eu-west-1",
  "networks": [
    { "name": "mainVpc", "cidr": "10.0.0.0/16" }
  ],
  "servers": [
    { 
      "name": "appServer", 
      "cpu": 8, 
      "ram": 32,
      "network": "mainVpc" 
    }
  ],
  "storages": [
    { "name": "dbStorage", "sizeGB": 2000 }
  ]
}
```

The generated JSON files are placed in the `src-gen/` directory.

## 🚀 How to Run the Project

### Prerequisites
- **Eclipse IDE** with Xtext 2.x installed
- **Java JDK** 11 or higher
- **Maven** (for command-line builds)

### Option 1: Run in Eclipse IDE

1. **Import the Project:**
   ```
   File → Import → Existing Projects into Workspace
   Select the d:\myInfraDsl directory
   Import all projects
   ```

2. **Generate Xtext Artifacts:**
   - Right-click on `GenerateMyDsl.mwe2`
   - Select **Run As → MWE2 Workflow**
   - This regenerates parser, serializer, and other components

3. **Launch Runtime Eclipse:**
   - Right-click on the `org.xtext.infra.mydsl` project
   - Select **Run As → Eclipse Application**
   - A new Eclipse instance will launch with your DSL plugin loaded

4. **Create a Test File:**
   - In the runtime Eclipse, create a new file with `.mydsl` extension
   - Start typing your infrastructure definition
   - Enjoy syntax highlighting, code completion, and validation!

5. **View Generated Output:**
   - After saving your `.mydsl` file, check the `src-gen/` folder
   - You'll find the generated JSON file with the same name as your infrastructure

### Option 2: Command Line Build

```bash
cd d:\myInfraDsl\org.xtext.infra.mydsl
mvn clean install
```

### Option 3: Generate Language Artifacts Only

If you just need to regenerate the Xtext infrastructure:

```bash
cd d:\myInfraDsl\org.xtext.infra.mydsl
# Run the MWE2 workflow
java -jar plugins/org.eclipse.equinox.launcher_*.jar \
  -application org.eclipse.emf.mwe2.launch.runtime.Mwe2Launcher \
  src/org/xtext/example/mydsl/GenerateMyDsl.mwe2
```

## 📂 Generated Files

When you build or run the workflow, Xtext generates:

- **src-gen/**: Parser, lexer, serializer, services
- **xtend-gen/**: Compiled Xtend code (Java)
- **model/generated/**: EMF Ecore metamodel and GenModel
- **bin/**: Compiled class files

**Note**: These directories are in `.gitignore` and should not be committed.

## 🧪 Testing

### Running Tests
```bash
cd org.xtext.infra.mydsl.tests
mvn test
```

### Creating Custom Tests
Add test cases in the `org.xtext.infra.mydsl.tests` project to validate:
- Grammar parsing
- Validation rules
- Generator output
- Scoping and cross-references

## 🔍 Troubleshooting

### Problem: "Cannot find MWE2 workflow"
**Solution**: Ensure all Xtext dependencies are properly installed in your Eclipse IDE.

### Problem: "Generated files not appearing"
**Solution**: 
1. Run the MWE2 workflow again
2. Refresh the project (F5)
3. Clean and rebuild the project

### Problem: "Validation errors not showing"
**Solution**: Make sure the runtime Eclipse is using the latest build. Close and relaunch it.

## 📚 Additional Resources

- [Xtext Documentation](https://www.eclipse.org/Xtext/documentation/)
- [EMF Documentation](https://www.eclipse.org/modeling/emf/)
- [Xtend Language](https://www.eclipse.org/xtend/)

## 👥 For Contributors

### Modifying the Grammar
1. Edit `src/org/xtext/example/mydsl/MyDsl.xtext`
2. Run the MWE2 workflow to regenerate
3. Refresh and rebuild all projects

### Adding Validation Rules
1. Edit `src/org/xtext/example/mydsl/validation/MyDslValidator.java`
2. Add methods annotated with `@Check`
3. Rebuild and test in runtime Eclipse

### Modifying the Generator
1. Edit `src/org/xtext/example/mydsl/generator/MyDslGenerator.xtend`
2. The Xtend compiler will regenerate Java code in `xtend-gen/`
3. Test the new generation output

## 📄 License

This project was created for educational purposes.

---

**Happy Infrastructure Modeling! 🎉**
