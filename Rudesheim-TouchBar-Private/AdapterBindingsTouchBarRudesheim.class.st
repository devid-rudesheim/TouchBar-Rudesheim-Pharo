"
Tells Spec2 which adapter builds each presenter on the Touch Bar. Presenters without a Touch Bar counterpart fall back to the stub adapters, which build nothing.
"
Class {
	#name : 'AdapterBindingsTouchBarRudesheim',
	#superclass : 'SpAdapterBindings',
	#category : 'Rudesheim-TouchBar-Private-Adapter',
	#package : 'Rudesheim-TouchBar-Private',
	#tag : 'Adapter'
}

{ #category : 'accessing' }
AdapterBindingsTouchBarRudesheim >> abstractAdapterClass [
	^ Rudesheim TouchBar AbstractAdapter.
]

{ #category : 'initialization' }
AdapterBindingsTouchBarRudesheim >> initializeBindings [
	super initializeBindings.

	SpStubAbstractAdapter allAdapters
		do:
		[ :each |
			bindings
				at:	each adaptingName
				ifAbsentPut:
				[
					each name.
				].
		].
]
