Class {
	#name : 'MoonWalkCell',
	#superclass : 'Cell',
	#instVars : [
		'value'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
MoonWalkCell class >> withValueToMove: aValue [

	^ self new initializeWithValueToMove: aValue
]

{ #category : 'action' }
MoonWalkCell >> applyBaseEffectTo: aSpaceship on: aGame [
    aGame move: aSpaceship a: value negated
]

{ #category : 'initialization' }
MoonWalkCell >> initializeWithValueToMove: aValue [

	value := aValue.
]

{ #category : 'initialization' }
MoonWalkCell >> targetsIn: aGame landingSpaceship: aSpaceship reversed: isReversed [ 
    | allSpaceships |
    allSpaceships := aGame spaceships collect: [ :s | s ].
    isReversed
        ifTrue: [ ^ OrderedCollection with: aSpaceship ]
        ifFalse: [ ^ allSpaceships copyWithout: aSpaceship ]

]
