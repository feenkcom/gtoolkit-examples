"
I store metadata for this package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser


"
Class {
	#name : #ManifestGToolkitExamples,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Examples-Manifest'
}

{ #category : #'meta-data' }
ManifestGToolkitExamples class >> description [ ^ 'I contain the code implementation of the Gtoolkit Examples engine.'
]

{ #category : #accessing }
ManifestGToolkitExamples class >> mustNotDependOn [
	^ {'Bloc'.
		'Brick'}
]

{ #category : #dependencies }
ManifestGToolkitExamples class >> mustOnlyDependOn [
	^ {
		'AST-Core'.
		'Announcements-Core'.
		'Collections-Sequenceable'.
		'Collections-Strings'.
		'Collections-Unordered'.
		'Collections-Weak'.
		'Colors'.
		'Debugging-Utils'.
		'Epicea'.
		'FileSystem-Core'.
		'FileSystem-Memory'.
		'Graphics-Display Objects'.
		'Iceberg'.
		'Kernel'.
		'Kernel-CodeModel'.
		'Network-Kernel'.
		'Network-MIME'.
		'Network-UUID'.
		'Polymorph-Widgets'.
		'Refactoring-Core'.
		'Refactoring-Environment'.
		'STON-Core'.
		'SUnit-Core'.
		'System-Announcements'.
		'System-Support'.
		'Transcript-NonInteractive'.
		'Zinc-HTTP'.
		'Zinc-Resource-Meta-Core'.
	}
]

{ #category : #testing }
ManifestGToolkitExamples class >> shouldValidateBaseline [
	^ true
]
