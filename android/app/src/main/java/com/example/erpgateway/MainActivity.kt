package com.example.erpgateway

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            MaterialTheme {
                Surface(modifier = Modifier.fillMaxSize()) {
                    Column(
                        modifier = Modifier.fillMaxSize().padding(24.dp),
                        horizontalAlignment = Alignment.Start,
                        verticalArrangement = Arrangement.spacedBy(12.dp)
                    ) {
                        Text("ERP Android Gateway", style = MaterialTheme.typography.headlineMedium)
                        Text("Starter build — not connected to a server.")
                        Text("Device registration: Not configured")
                        Text("SIM capability audit: Not implemented")
                        Text("SMS / Call execution: Disabled")
                        Text("This safe starter requests no SMS or call permissions.")
                    }
                }
            }
        }
    }
}
