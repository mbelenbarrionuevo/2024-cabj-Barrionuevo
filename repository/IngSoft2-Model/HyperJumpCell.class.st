Class {
	#name : 'HyperJumpCell',
	#superclass : 'Cell',
	#instVars : [
		'collectionOfValues',
		'currentValue',
		'conversor'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
HyperJumpCell class >> withConversor: arg1 andValues: arg2 [

	^ self new initializeWithConversor: arg1 andValues: arg2
]

{ #category : 'action' }
HyperJumpCell >> applyEffectToAll: targets on: aGame [
	| jumpDistance |
	targets ifEmpty: [ ^ self ].
	jumpDistance := conversor convert: currentValue.
	
	self nextValue.
	targets do: [ :target | aGame move: target a: jumpDistance ]
]

{ #category : 'initialization' }
HyperJumpCell >> initializeWithConversor: arg1 andValues: arg2 [

	conversor := arg1.
	collectionOfValues := arg2.
	currentValue := collectionOfValues at: 1
]

{ #category : 'accessing' }
HyperJumpCell >> nextValue [

	| tmp1 tmp2 |
	tmp1 := collectionOfValues indexOf: currentValue.
	tmp2 := tmp1 + 1.
	tmp2 > collectionOfValues size ifTrue: [ tmp2 := 1 ].
	currentValue := collectionOfValues at: tmp2
]
