Class {
	#name : 'AdapterBindingsTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests',
	#package : 'Rudesheim-TouchBar-Private-Tests'
}

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAbstractAdapterClass [
	self
		assert:	Rudesheim TouchBar AdapterBindings new abstractAdapterClass
		equals:	Rudesheim TouchBar AbstractAdapter.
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
		yourself.
]

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAllAdapters [
	self
		assert:	Rudesheim TouchBar AbstractAdapter allAdapters asSet
		equals:
		{
			Rudesheim TouchBar BoxAdapter.
			Rudesheim TouchBar ButtonAdapter.
			Rudesheim TouchBar SliderAdapter.
			Rudesheim TouchBar PopoverAdapter.
			Rudesheim TouchBar ScrollableAdapter
		} asSet.
]

{ #category : 'tests' }
AdapterBindingsTouchBarRudesheimTest >> testAbstractAdapterIsAbstract [
	self
		assert:	Rudesheim TouchBar AbstractAdapter isAbstract;
		deny:	Rudesheim TouchBar ButtonAdapter isAbstract;
		yourself.
]
