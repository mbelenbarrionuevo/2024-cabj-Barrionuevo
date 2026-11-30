Class {
	#name : 'Card',
	#superclass : 'Object',
	#instVars : [
		'spaceshipAffected'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Card class >> resolveTarget: aTarget in: aGame [
	^ aGame spaceships resolve: aTarget
]

{ #category : 'instance creation' }
Card class >> toDoEffectFor: aSpaceshipId [

	^ self new initializeToDoEffectFor: aSpaceshipId
]

{ #category : 'comparing' }
Card >> = aCard [

	^ self class == aCard class
]

{ #category : 'effect' }
Card >> activateEffectOn: aGame forSpaceship: anId [
	
	aGame activateCard: self

]

{ #category : 'effect' }
Card >> applyEffectOn: throwResult for: spaceshipId [

	^ throwResult
]

{ #category : 'initialization' }
Card >> cellIndex [
    ^ nil

]

{ #category : 'action' }
Card >> deactivate [

	^ true
]

{ #category : 'initialization' }
Card >> initializeToDoEffectFor: aSpaceshipId [

	spaceshipAffected := aSpaceshipId
]

{ #category : 'initialization' }
Card >> isReversePolarity [
    ^ false

]

{ #category : 'initialization' }
Card >> targetIdOf: aTarget [
    (aTarget respondsTo: #id)
        ifTrue: [ ^ aTarget id ]
        ifFalse: [ ^ aTarget ]

]
