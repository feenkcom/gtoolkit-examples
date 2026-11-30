Extension { #name : #GtExampleWithResult }

{ #category : #'*GToolkit-Examples-Tools' }
GtExampleWithResult >> gtLiveFor: aView [
	<gtView>
	^ aView explicit
		title: 'Result';
		priority: 15;
		stencil: [ (result returnValue gtViewsFor: GtPhlowEmptyView new)
				asElementDo: [ :e | 
					e
						margin: (BlInsets all: 10);
						background: Color white;
						addAptitude: BrShadowAptitude new ] ];
		actionButtonIcon: BrGlamorousVectorIcons inspect
			action: [ :b | b phlow spawnObject: result returnValue ]
]
