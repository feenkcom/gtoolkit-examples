"
I am a browser for exploring which packages containing examples that are missing `<return:>` pragmas, and repairing them.

NB: Work in progress
"
Class {
	#name : #GtExampleReturnPragmas,
	#superclass : #Object,
	#instVars : [
		'packagesMissingReturnPragmas',
		'packages',
		'classes',
		'examples'
	],
	#category : #'GToolkit-Examples-ReturnPragmas'
}

{ #category : #'instance creation' }
GtExampleReturnPragmas class >> forClasses: aClassCollection [
	^ self new
		classes: aClassCollection;
		yourself
]

{ #category : #'instance creation' }
GtExampleReturnPragmas class >> forExamples: aGtExampleCollection [
	^ self new
		examples: aGtExampleCollection;
		yourself
]

{ #category : #'instance creation' }
GtExampleReturnPragmas class >> forPackages: aPackageCollection [
	^ self new
		packages: aPackageCollection;
		yourself
]

{ #category : #updating }
GtExampleReturnPragmas >> addReturnPragmasRefactoring [
	| namespace |
	namespace := RBNamespace new.
	self allGtExamplesWithoutReturnPragmas
		do: [ :m | m addReturnPragmasRefactoring: namespace ].
	^ namespace
]

{ #category : #querying }
GtExampleReturnPragmas >> allGtExamplesWithReturnPragmas [
	^ self gtExampleMethods select: #isGtExampleWithReturnPragma
]

{ #category : #querying }
GtExampleReturnPragmas >> allGtExamplesWithoutReturnPragmas [
	^ self gtExampleMethods select: #isGtExampleWithoutReturnPragma
]

{ #category : #updating }
GtExampleReturnPragmas >> checkReturnPragmasRefactoring [
	| namespace |
	namespace := RBNamespace new.
	self allGtExamplesWithReturnPragmas
		do: [ :m | m checkReturnPragmasRefactoring: namespace ].
	^ namespace
]

{ #category : #accessing }
GtExampleReturnPragmas >> classes [
	^ classes
]

{ #category : #accessing }
GtExampleReturnPragmas >> classes: anObject [
	classes := anObject
]

{ #category : #querying }
GtExampleReturnPragmas >> classesMissingReturnPragmas [
	^  self classes
					select: [ :c | c gtExamplesWithoutReturnPragmas notEmpty ] 
]

{ #category : #querying }
GtExampleReturnPragmas >> classesWithExamples [
	^ (self classes select: #hasGtExamples) sorted
]

{ #category : #initialization }
GtExampleReturnPragmas >> defaultPackages [
	"We only want by default packages that are actually in loaded repos that we can commit to."

	| defaultPackages |
	defaultPackages := (IceRepository registry flatCollect: #packages)
			select: #isLoaded.

	self
		assert: defaultPackages notEmpty
		description: 'There are no packages in loaded repos.'.

	^ defaultPackages collect: [ :p | p package asPackage ]
]

{ #category : #accessing }
GtExampleReturnPragmas >> examples [
	^ examples
]

{ #category : #accessing }
GtExampleReturnPragmas >> examples: anObject [
	examples := anObject
]

{ #category : #querying }
GtExampleReturnPragmas >> gtExampleMethods [
	self isForPackages
		ifTrue: [ ^ (self packages flatCollect: #gtExamplesContained) collect: #method ].
	self isForClasses
		ifTrue: [ ^ (self classes flatCollect: #gtExamples) collect: #method ].
	self assert: self isForExamples.
	^ self examples select: #isGTExampleMethod
]

{ #category : #testing }
GtExampleReturnPragmas >> isForClasses [
	^ self classes isNotNil
]

{ #category : #testing }
GtExampleReturnPragmas >> isForExamples [
	^ self examples isNotNil
]

{ #category : #testing }
GtExampleReturnPragmas >> isForPackages [
	"Default case"

	^ self classes isNil and: [ self examples isNil ]
]

{ #category : #accessing }
GtExampleReturnPragmas >> packages [
	^ packages ifNil: [ packages := self defaultPackages ]
]

{ #category : #accessing }
GtExampleReturnPragmas >> packages: aPackageCollection [
	packages := aPackageCollection
]

{ #category : #querying }
GtExampleReturnPragmas >> packagesMissingReturnPragmas [
	^ packagesMissingReturnPragmas
		ifNil: [ packagesMissingReturnPragmas := self packages
					select: [ :p | p gtExamplesWithoutReturnPragmas notEmpty ] ]
]

{ #category : #querying }
GtExampleReturnPragmas >> packagesWithExamples [
	^ (self packages select: #hasGtExamples) sorted
]
