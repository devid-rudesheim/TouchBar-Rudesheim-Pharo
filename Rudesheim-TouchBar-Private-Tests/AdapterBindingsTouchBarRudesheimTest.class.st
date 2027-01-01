Class {
	#name : 'AdapterBindingsTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Adapter',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Adapter'
}

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAbstractAdapterClassIsAbstract [
	self
		assert:	Rudesheim TouchBar AdapterBindings new abstractAdapterClass isAbstract.
]

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAbstractAdapterIsAbstract [
	self
		assert:	Rudesheim TouchBar AbstractAdapter isAbstract;
		deny:	Rudesheim TouchBar ButtonAdapter isAbstract;
		yourself.
]

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAdaptingNames [
	self
		assert:	Rudesheim TouchBar BoxAdapter adaptingName
		equals:	#BoxAdapter;
		assert:	Rudesheim TouchBar ButtonAdapter adaptingName
		equals:	#ButtonAdapter;
		assert:	Rudesheim TouchBar SliderAdapter adaptingName
		equals:	#SliderAdapter;
		assert:	Rudesheim TouchBar PopoverAdapter adaptingName
		equals:	#TouchBarPopoverAdapter;
		yourself.
]
