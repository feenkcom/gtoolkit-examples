"
I declare the allowed dependencies of {{gtPackage:GToolkit-Examples-STON}}.
"
Class {
	#name : #ManifestGToolkitExamplesSTON,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Examples-STON'
}

{ #category : #dependencies }
ManifestGToolkitExamplesSTON class >> mustOnlyDependOn [
	^ {'Collections-Strings'.
		'GToolkit-Examples'.
		'Kernel'.
		'STON-Core'}
]
