Class {
	#name : 'BackendTouchBarRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-TouchBar-Private-Tests-Backend',
	#package : 'Rudesheim-TouchBar-Private-Tests',
	#tag : 'Backend'
}

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testAdapterBindingsClass [
	self
		assert:	Rudesheim TouchBar Backend new adapterBindingsClass
		equals:	Rudesheim TouchBar AdapterBindings.
]

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testBackendName [
	self
		assert:	Rudesheim TouchBar Backend backendName
		equals:	#TouchBar.
]

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testDefaultConfiguration [
	self
		assert:
		(
			Rudesheim TouchBar Backend new
				defaultConfigurationFor:	SpApplication new
		) class
		equals:	Rudesheim TouchBar Configuration.
]

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testDeferRunsTheBlock [
	self
		assert:
		(
			Rudesheim TouchBar Backend new
				defer:
				[
					42.
				]
		)
		equals:	42.
]

{ #category : 'tests' }
BackendTouchBarRudesheimTest >> testFoundByName [
	self
		assert:
		(
			SpApplicationBackend
				findBackendNamed:	#TouchBar
		) class
		equals:	Rudesheim TouchBar Backend.
]
