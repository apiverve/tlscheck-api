using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.TLSChecker
{
    /// <summary>
    /// Query options for the TLS Checker API
    /// </summary>
    public class TLSCheckerQueryOptions
    {
        /// <summary>
        /// The host to check the TLS/SSL configuration for. It is probed exactly as given, so www.example.com and example.com are checked separately; a scheme or path is dropped
        /// </summary>
        [JsonProperty("domain")]
        public string Domain { get; set; }

        /// <summary>
        /// The port to connect to (usually 443 for HTTPS)
        /// </summary>
        [JsonProperty("port")]
        public int? Port { get; set; }
    }
}
