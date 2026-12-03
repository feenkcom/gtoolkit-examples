Extension { #name : #GtExampleReturnPragmas }

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtClassesWithExamplesFor: aView [
	<gtView>
	self isForClasses ifFalse: [^ aView empty].
	^ aView columnedList
		title: 'Example Classes';
		priority: 10;
		items: [ self classes ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Class'
			text: [ :each | each gtDisplayString ]
			width: 300;
		column: '# Examples (including noTest)'
			text: [ :each | each gtExamplesContained size ]
			width: 200;
		column: '# Examples with return: pragmas'
			text: [ :each | each gtExamplesWithReturnPragmas size ]
			width: 200;
		column: '# Examples  without return: pragmas'
			text: [ :each | each gtExamplesWithoutReturnPragmas size ]
			width: 200;
		actionUpdateButton;
		send: [ :each | GtExampleReturnPragmas forClasses: {each} ]
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtExamplesMissingReturnPragmaFor: aView [
	<gtView>
	self allGtExamplesWithoutReturnPragmas ifEmpty: [ ^ aView empty ].
	^ aView columnedList
		title: 'Examples missing return:';
		priority: 30;
		items: [ self allGtExamplesWithoutReturnPragmas ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Value' text: [ :each | each gtDisplayString ];
		actionButtonIcon: BrGlamorousVectorIcons repair
			tooltip: 'Add return: pragmas'
			action: [ :aButton :aTab | aButton phlow spawnObject: self addReturnPragmasRefactoring ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtExamplesWithReturnPragmaFor: aView [
	<gtView>
	self allGtExamplesWithReturnPragmas ifEmpty: [ ^ aView empty ].
	^ aView columnedList
		title: 'Examples with return:';
		priority: 35;
		items: [ self allGtExamplesWithReturnPragmas ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Value' text: [ :each | each gtDisplayString ];
		column: 'Return:' text: [ :each | each returnPragmaClass ];
		actionButtonIcon: BrGlamorousVectorIcons repair
			tooltip: 'Check return: pragmas'
			action: [ :aButton :aTab | aButton phlow spawnObject: self checkReturnPragmasRefactoring ];
		actionUpdateButton
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas class >> gtInstanceButtonFor: anAction [
	<gtClassAction>
	^ anAction button
		tooltip: 'Inspect return pragmas';
		priority: 10;
		icon: BrGlamorousVectorIcons playinspect;
		action: [ :aButton | aButton phlow spawnObject: self new]
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtPackagesMissingReturnPragmasFor: aView [
	<gtView>
	self isForPackages ifFalse: [^ aView empty].
	self packagesMissingReturnPragmas ifEmpty: [ ^ aView empty ].
	^ aView columnedList
		title: 'Packages missing return:';
		priority: 20;
		items: [ self packagesMissingReturnPragmas ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Package'
			text: [ :each | each gtDisplayString ]
			width: 300;
		column: '# Examples (including noTest)'
			text: [ :each | each gtExamplesContained size ]
			width: 200;
		column: '# Examples with return: pragmas'
			text: [ :each | each gtExamplesWithReturnPragmas size ]
			width: 200;
		column: '# Examples  without return: pragmas'
			text: [ :each | each gtExamplesWithoutReturnPragmas size ]
			width: 200;
		actionUpdateButton;
		send: [ :each | GtExampleReturnPragmas forPackages: {each} ]
]

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleReturnPragmas >> gtPackagesWithExamplesFor: aView [
	<gtView>
	self isForPackages ifFalse: [^ aView empty].
	^ aView columnedList
		title: 'Example Packages';
		priority: 10;
		items: [ self packagesWithExamples ];
		column: 'Index'
			text: [ :eachItem :eachIndex | eachIndex asRopedText foreground: Color gray ]
			width: 45;
		column: 'Package'
			text: [ :each | each gtDisplayString ]
			width: 300;
		column: '# Examples (including noTest)'
			text: [ :each | each gtExamplesContained size ]
			width: 200;
		column: '# Examples with return: pragmas'
			text: [ :each | each gtExamplesWithReturnPragmas size ]
			width: 200;
		column: '# Examples  without return: pragmas'
			text: [ :each | each gtExamplesWithoutReturnPragmas size ]
			width: 200;
		actionUpdateButton;
		send: [ :each | GtExampleReturnPragmas forPackages: {each} ]
]
