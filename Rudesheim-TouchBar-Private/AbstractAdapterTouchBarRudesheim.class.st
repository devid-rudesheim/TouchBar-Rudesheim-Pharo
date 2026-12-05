"
Base of the TouchBar adapters. The Touch Bar has no counterpart for most of the Spec2 adapter protocol (colors, borders, focus, drag and drop, ...), so those messages are accepted and ignored here.
"
Class {
	#name : 'AbstractAdapterTouchBarRudesheim',
	#superclass : 'SpAbstractAdapter',
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
AbstractAdapterTouchBarRudesheim class >> adaptingName [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
AbstractAdapterTouchBarRudesheim class >> allAdapters [
	^ self allSubclasses.
]

{ #category : 'testing' }
AbstractAdapterTouchBarRudesheim class >> isAbstract [
	^ self == Rudesheim TouchBar AbstractAdapter.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> add: aWidgetObject [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> addPresenterIn: aWidgetObject
withSpecLayout: aSpecObject [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> bindKeyCombination: aShortcutObject
toAction: anActionBlockClosure [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> borderColor: aColorColor [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> borderWidth: aWidthNumber [
	^ self.
]

{ #category : 'accessing' }
AbstractAdapterTouchBarRudesheim >> bridge [
	^ Rudesheim TouchBar Bridge uniqueInstance.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> color: aColorColor [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> dragEnabled: anEnabledBoolean [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> dropEnabled: anEnabledBoolean [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> enabled: anEnabledBoolean [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> hRigid [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> hShrinkWrap [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> hSpaceFill [
	^ self.
]

{ #category : 'testing' }
AbstractAdapterTouchBarRudesheim >> isVisible [
	^ true.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> layout: aLayoutObject [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> removeSubWidgets [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> setBalloonText: aTextString [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> takeKeyboardFocus [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> useProportionalLayout [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> vRigid [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> vShrinkWrap [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> vSpaceFill [
	^ self.
]

{ #category : 'spec protocol' }
AbstractAdapterTouchBarRudesheim >> when: anAnnouncementObject
do: aBlockBlockClosure [
	^ self.
]
