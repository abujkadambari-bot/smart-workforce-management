import React from 'react';
import { View, Text, StyleSheet, StatusBar } from 'react-native';

export default function App() {
	return (
		<View style={styles.container}>
			<StatusBar barStyle="light-content" />
			<Text style={styles.logo}>GRAPHIX</Text>
			<Text style={styles.subtitle}>Smart Workforce Management</Text>
			<Text style={styles.portal}>Admin Portal</Text>
			<Text style={styles.status}>Application Setup Successful</Text>
		</View>
	);
}

const styles = StyleSheet.create({
	container: {
		flex: 1,
		backgroundColor: '#6D28D9',
		alignItems: 'center',
		justifyContent: 'center',
	},
	logo: {
		fontSize: 42,
		fontWeight: 'bold',
		color: '#FFFFFF',
		letterSpacing: 4,
	},
	subtitle: {
		fontSize: 16,
		color: '#E9D5FF',
		marginTop: 10,
	},
	portal: {
		fontSize: 24,
		fontWeight: '600',
		color: '#FFFFFF',
		marginTop: 40,
	},
	status: {
		fontSize: 14,
		color: '#DDD6FE',
		marginTop: 15,
	},
});
