Class {
	#name : 'Cell',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'action' }
Cell >> applyBaseEffectTo: aSpaceship on: aGame [
]

{ #category : 'action' }
Cell >> applyEffectTo: aSpaceship on: aGame [
	
	| targets |
	targets := self
		           targetsIn: aGame
		           landingSpaceship: aSpaceship
		           reversed: (aGame isReversedCell: self).
	self applyEffectToAll: targets on: aGame
]

{ #category : 'action' }
Cell >> applyEffectToAll: targets on: aGame [
	targets do: [ :target | self applyBaseEffectTo: target on: aGame ]
]

{ #category : 'action' }
Cell >> targetsIn: aGame landingSpaceship: aSpaceship reversed: isReversed [

| allSpaceships |
allSpaceships := aGame spaceships collect: [ :s | s ]. 
isReversed
 		ifTrue: [ ^ allSpaceships copyWithout: aSpaceship ]
		ifFalse: [ ^ OrderedCollection with: aSpaceship ]
]
