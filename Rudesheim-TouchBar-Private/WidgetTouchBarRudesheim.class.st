"
A Touch Bar item built for one Spec2 presenter: the identifier under which the NSTouchBar lists it and the Objective-C item itself.
"
Class {
	#name : 'WidgetTouchBarRudesheim',
	#superclass : 'Object',
	#instVars : [
		'identifier',
		'item'
	],
	#category : 'Rudesheim-TouchBar-Private-Widget',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Widget'
}

{ #category : 'instance creation' }
WidgetTouchBarRudesheim class >> identifier: anIdentifierString
item: anItemObjectObjectiveCRudesheim [
	^ self new
		identifier:	anIdentifierString;
		item:	anItemObjectObjectiveCRudesheim;
		yourself.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> identifier [
	^ identifier.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> identifier: anIdentifierString [
	identifier := anIdentifierString.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> item [
	^ item.
]

{ #category : 'accessing' }
WidgetTouchBarRudesheim >> item: anItemObjectObjectiveCRudesheim [
	item := anItemObjectObjectiveCRudesheim.
]
