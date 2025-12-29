package org.xtext.example.mydsl.generator

import org.eclipse.emf.ecore.resource.Resource
import org.eclipse.xtext.generator.AbstractGenerator
import org.eclipse.xtext.generator.IFileSystemAccess2
import org.eclipse.xtext.generator.IGeneratorContext
import org.xtext.example.mydsl.myDsl.Infrastructure
import org.xtext.example.mydsl.myDsl.Serveur
import org.xtext.example.mydsl.myDsl.Reseau
import org.xtext.example.mydsl.myDsl.Stockage

class MyDslGenerator extends AbstractGenerator {

	override void doGenerate(Resource resource, IFileSystemAccess2 fsa, IGeneratorContext context) {
		// On récupère l'infrastructure racine définie dans votre test .mydsl
		val infra = resource.allContents.filter(Infrastructure).head
		
		if (infra !== null) {
			// Génère le fichier JSON dans le dossier src-gen (Étape 5 du TP)
			fsa.generateFile(infra.name + ".json", infra.compile)
		}
	}

	def compile(Infrastructure infra) '''
		{
		  "infrastructure": "«infra.name»",
		  "region": "«infra.region»",
		  "networks": [
		    «FOR n : infra.elements.filter(Reseau) SEPARATOR ','»
		    { "name": "«n.name»", "cidr": "«n.cidr»" }
		    «ENDFOR»
		  ],
		  "servers": [
		    «FOR s : infra.elements.filter(Serveur) SEPARATOR ','»
		    { 
		      "name": "«s.name»", 
		      "cpu": «s.cpu», 
		      "ram": «s.ram»,
		      "network": "«s.inNetwork?.name»" 
		    }
		    «ENDFOR»
		  ],
		  "storages": [
		    «FOR st : infra.elements.filter(Stockage) SEPARATOR ','»
		    { "name": "«st.name»", "sizeGB": «st.sizeGB» }
		    «ENDFOR»
		  ]
		}
	'''
}