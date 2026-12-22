Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F23606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 06:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WVfea6up
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2107410E12F;
	Tue, 22 Dec 2026 06:33:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E79810E12F
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 06:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797921110; x=1829457110;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=dwfvXZAneYKbaSXb1+vAoeTNfaXyGIqfiMLy9HYBO08=;
 b=WVfea6upr8P4vnK9mnnCQnD88QJwiw7tRu03OOYG9v28a0XdHey9zygH
 aT55nOrLdv2qF5g+Trkb29EMormXH1TcuXn5VigVU03aFsvwCCQOLNvkp
 gm7g/QD08JtdTp6uWZ0wk2J3RoNzwApHk+7cSsy3zyP4/pByetXxfdtI7
 uQByavbf1q6e7QuIFagp03He+705lz4kHumuS/7/KvrhuSB9gamvifdIZ
 yjIGEPftV2oczMNoKG8mHBMfBWpTh/7JTLfGx1t6pA8S/OUZYwQG6klic
 xPMiQGZ7ulVytC+xgkYV1mjj/fruuTj+bhl4HxEtVhSHI8eWW+h5jmdBK w==;
X-CSE-ConnectionGUID: BwdcSZ5jR9OOL3/2zYuQgQ==
X-CSE-MsgGUID: Ip/IMe++QxStjOzh/1tZ4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6907097"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6907097"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:50 -0800
X-CSE-ConnectionGUID: rW2lW1L9RfO1tBEUyDK/Ug==
X-CSE-MsgGUID: LvqnoM0zRiKzfP/hfoSuKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18679242"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:31:49 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HW+dD8NES7o+xeolUjrH12oTFHJrPx3DcaTEdWBiXRd4KyFbVrZgjI7ObuqvrlSyP8PmnXC98d6/DIkURNu5gApHaArrQgmX3ODz96cxlmDycSwI/lFuJX6Aiyxfzgncs3nIWvBsX8vS3J2k7BfYzgrnpbvWJxnZoRZ259KMZTeSwf/2x3oMyDZyZ6wtXt0DWNxeFIqMqXrxoBeGUdLcFEaemHx2O5oheIcX6fvwvhnLeIDIrJ4K29uFLzOD+4MnxV0Pd1zQOv8GjWbllpxMJ9VQUyuv4LWMruyioV6VSvBOvibokQltcjk3DSsr/0f5S3SLY6FLqy73ZuFnagiluA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dwfvXZAneYKbaSXb1+vAoeTNfaXyGIqfiMLy9HYBO08=;
 b=GJSK0yUChhUzXlhUHt0+71gpa+Y4qKbohX18vcMRPx3cHTWxRANOlFpUMz7SS7KW0s9PT3HSgBgM32C1FAoHw7xhDNpwyOB032sVPVEelphCNHlIQpIxomNPhaxCOM6EpovSdW6l+pj4o+pyZtS3o8OOS7xKaS1GgMimTG/PnAGymOs2j3Uve79x4x0sQ8fSm1J6NscwffJSN12j/2XYy2mlOSLpuAiGuAPRCTN6a/ePDRl1nnxOY2YMXhgHhWJ8Kc3gaUt6RATn7Mk88dk6q1mGEpDVtKmLd3VdESC86eEkdLHwkitgmdPhrXSHZidezR12LSSjw0tg2MwcqKDdIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 PH8PR11MB7118.namprd11.prod.outlook.com (2603:10b6:510:216::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Tue, 22 Dec 2026 06:31:41 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 06:31:41 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "B,
 Jeevan" <jeevan.b@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/kms_psr2_sf: Check display version for
 PSR2 Early Transport
Thread-Topic: [PATCH i-g-t] tests/intel/kms_psr2_sf: Check display version for
 PSR2 Early Transport
Thread-Index: AQHdkds2vUbVpLy2J06kR2JN6nGjU7domHyA
Date: Tue, 22 Dec 2026 06:31:41 +0000
Message-ID: <f860abe0c3de056b245ee1a2d2771deb469a0bfd.camel@intel.com>
References: <20261222060953.1976876-1-jeevan.b@intel.com>
In-Reply-To: <20261222060953.1976876-1-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|PH8PR11MB7118:EE_
x-ms-office365-filtering-correlation-id: 3432e995-8d17-4dfc-606a-08df5ff53daa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|56012099006|3023799007|18002099003|22082099003|261102123227099003|261009223027099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: gB1Mc8ZjPVRRiUJF0Jyyf58vkEHtte3/ZWtdZ3GPa4etuBuZhZD0fye5rpcqa97zc9ZuhCqxeiRAe3Vizl9tmgmrAxNwxexu/Gr5ozrq5BHKwCLEr3l6SgHKrnTJqCV3pcaSTOCbKMjzjOxNuLahxVjayz7iugCWLgzdocd53haupv9W8bwWPgQ2y6CePFYLvom+6I+DkVVb57HaIFcXGFEGp9mzaggVgOwLXqb2IZNUbeb+DYv1aGApRSXnASKtkEoRHSO59Dm0TfqwQgvqKBlGyeeQlGrxc785xczfO0bgRapj16erXZdBbnbrdM3O6jnHa8JsWdoUw3QuQlDqDhEscXZP9Qqi4JhPFyKw49Gd3nPm2iLiUXU2NnvKsGfePni1t5kDeioGcFQN0qHLSyWRlPcGaFgL4Rw2IPJz81Ve8tSqUrITjcXxLQwuL335FfQfzmIQB5GcUJKfJUk7AXvB4TxwNYRD8LH4v2yRUQngOOmg1RJSd1urAuqY4Rfq69aFuG7eHMJJSJik9nWiWj1WoCVDtIaM0yJzrfAHCVLdWW9hWSZmNOLWAP22k64clKXP14BqleR42heuKNpCSRrY1DUulvUa7ZOoVr2hAt0kwpyD4czJY4ImvzVDOwIySlLjggOscyGZT7/XgEY9crqQTXPvb/an+hjb5+SjTOAHWT1T44ytOy5slB3RUVZtF+lWkbegjtOonL2I6jtXpyTYaMcKdBoIEXx3TwXtBmc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(56012099006)(3023799007)(18002099003)(22082099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MUZaamlCL29Wb2s0L0FTMUxzNUdYZHAwVlF3Q0gwMmRPcWVuTFZsU0RiVXl1?=
 =?utf-8?B?Wi9EZ3d0bXFiUjhDZXp6b1dDTUVvVFBnSmtiUWJTVVJKbkRzcktlUVBFR1Bm?=
 =?utf-8?B?aXdiMGJSYzhlNk9EdnlsZEcwVXkvMW5ZYUdGNFNPVmZ4UWhSMzA3Zk9OT1Fr?=
 =?utf-8?B?MjBqMHZFR0tBQjNlc3Q1Um1DM3RtSVpuUHl5VkZGKzN2OVZTdlA4SWVPejRK?=
 =?utf-8?B?T0pyMGNGd2Y4dTFGSXM3bXdjcHlvWTFBTnNlK0s3dGFFMnpPaEZrQ2MrTUlR?=
 =?utf-8?B?UjU0OGgvbGZNQnlpR1QrcXJ3Mkl5UEdleHpxa1Rob1d0bFQxYjU1Y2hNSTRQ?=
 =?utf-8?B?dWptQ3dseHhyWDIrWmJWM056ajBRcXByL1JSMmsvMHJtK2JrTnE0UG1Qem1P?=
 =?utf-8?B?R0phQkVQNG9vOTF4ZUJtR21MK2IwdW9oZFZnMGJmRTFZbXBabmNpUGNNUEov?=
 =?utf-8?B?U1grVEQ2WUhjMW1teHR3WktWVVQrUkpXdDR0M1Voa0xKZ1ZvSENyMndLUDMz?=
 =?utf-8?B?cm1GZHkvKzVTY2NlT3dENHRVa1dQaHJETzYrcFlzOEZmNUxraDExUWpkWTFa?=
 =?utf-8?B?WjdOZk9tci9rV2RSaExIdlk0NmpneGd5V09FM3pMWkx3MS9mVXZvRmgzVElk?=
 =?utf-8?B?V3p3MnFTZkVvSlNWV1diYTRWZ25vUS9zdVJFTDFvUE9NYkhmV3lPUGxRREk2?=
 =?utf-8?B?MkM5Uy9WaUJaSjZCOVpCdnVDck53RS9CcDQ2Ymx6S2FsMU1ZYUwvTGo0WnU3?=
 =?utf-8?B?bGhnUDVFc3VxVHo3MS9FSmtVOUtkWU9xZXhHRUZ4ZEdoMUNpVzRyQmlsdW81?=
 =?utf-8?B?eCswSTBhVkxyb292bnhjQjhXKzZlWE9pU0h1c0wzWnhQV0tiNnpyMXZ0T0lr?=
 =?utf-8?B?LzBUcVBJWjRrTHg1YlhZa2xONU5rNjNMamx5Q0VXV2JPUUVQcmpWS3FNd0Ex?=
 =?utf-8?B?cjNBUE84dXVvQnpkVXVycVVTRDQ2ZGl0d3MrSFo2RjNNOUlPbzROUk9JdVJ5?=
 =?utf-8?B?ZG9nY3Z5R1dzSUs3SSs1QTY5ZTJjNDZ1TTNjVmRIcWdSNWd3VVFJWDkweFRr?=
 =?utf-8?B?TjV4RGZaQmN0dXRzKy9KemFmQVdtTk90YWkvMG16NXVNZXFZTDV1RVRkTzFY?=
 =?utf-8?B?ZXJMR28vMWJyZTRVd1Baa2lzWWRtK3JzclMxL3J2VmJrdXd0OCtBd0lYLzBj?=
 =?utf-8?B?ZVFZNHFJTHRySEZwcktleWE2MjNhYkpkcmgzUEVvR3N2TllvWW15Y3FoZ2pP?=
 =?utf-8?B?OFhRcCsySzRBT1laM0NRZHdsT1BMdHNXc201SUo2TnVjZXc4aWE3ZE40c1ZE?=
 =?utf-8?B?SFZ2OUdUUC9YUjVkc1N6SjZNUGQvUEVBcWdsNTRaNVdnZlpBMGFLT0hnUUZX?=
 =?utf-8?B?SG1TZlFiRE1FeW13UnBpeGVSa1VUUVpjTGF4U2xETVFrNmFJWlRqem1ybE01?=
 =?utf-8?B?ZFZpVjhVa0FieUluV3I3dCtORXBIYm1hYk1EUzliM2c3Mk1CRmRsNFNDQ1dG?=
 =?utf-8?B?UnEvUWQ2eWZ3M29XKzIyVEV3K3dQNmxVd0VEOHQyKzVSeVArTFIzaHJEd0tm?=
 =?utf-8?B?ZXpxZmxkdjFtVDF4LzRTK1JnWE9IaTlCbWFDUjB6VGVLU0l4dVNGNE5taEZk?=
 =?utf-8?B?Vkxyb29QYUo2dmR5VmlKMEc1c0gxQ2tlaHdHYTl1MWh2SkR2NnZBNHdjT2Y4?=
 =?utf-8?B?UG4zcksvNlp1SHVpa3JTeHMxY0wzTHhqbHBoVitzRnRjdUVwWjk0VEdyWjFr?=
 =?utf-8?B?VU90d2YxRm5TVE5MSVNCZTd6cU8wMkpZQ0QyYTIwRFVCRnN4V3N2WDJJWWlO?=
 =?utf-8?B?WFczOWRWUXNBc1ZSNHpjODhOQTlwdDNjMTVRSmxSWUw4YjE0VkNKd3llZFI2?=
 =?utf-8?B?Y3ZxaU1JcDNjcy9VUFYzSWd5UjltM2tpaHRJUVNVUEREWllxTHlmRGN4UE95?=
 =?utf-8?B?T3pNZnR3dWxiTWt1cnhZSTBQRHF1MFdXTHVxWGkyYzFqWlhtZ3AwOHp3RWRJ?=
 =?utf-8?B?eEZ6bStqbEFJeFBMRFFHSHpwaFo0TkV4d0VMWExqM1prNmVpS3Vsb1VwY3Rl?=
 =?utf-8?B?c1dBeTFhU2lVRDNVQ2U0SkUrbEY0amV3cDBxdnpkQWVHREpSZjY0T21FMXhB?=
 =?utf-8?B?Z0pCWnpxUG1qUnBkVkNxUVQzakFocWN6akt3a0d2MVZUT3pFeHJoRDdNM2JJ?=
 =?utf-8?B?dFJJRUU4d2xnQXZSSnVYeFdXaFk1SjdPdk1Qem43NGhTRGhIek5JVmxaOHBP?=
 =?utf-8?B?RnF2T29mZ29iRWViM1JpVWZRbGpzRzBManU5eTZpT1V1VDlnNHVBaU10bUtw?=
 =?utf-8?B?L0I4RmJkTmVkckl4a3JydGtuT3NxR2psZG9tVklWTVBJUmtPWXJwOUVxNTJI?=
 =?utf-8?Q?tEtT5A7qo1CvYdAg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <965C4139705E1E42BF0ADC124CA37A89@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: h4UztpeqHsBN14F8Q04TA6dkjt+hLKiP9gYgvpJEYZkUsswHT/Ui6D1d2wnCcgZlmzo+woSVadZa0AG5RDB4YHlPLly5aO+3QLbxPxjeqSNGi3PZVhdSReAkEe8DWX4zer3qinNEHKVzhJtR1Jix/FrJyY/ipACf1BHAmHYi7tlKMquc5FtjilBN5XqTIzcwoadku/p3iqkbX3xNB4VDqga6R+za22xz5QfoMk+5d9OBSIRLt+jVPpzLZV8L/TA0BGyWqF5/Nv0901zhMJjMWhFIf63tzbbVt6ie8r2y22WIL2/d1QoE6msHbxdRVcEgS2ATU7SLQhFCOot6a+kxrQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3432e995-8d17-4dfc-606a-08df5ff53daa
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:31:41.5694 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X84qyk0LuEhluH0F4oX52fs948ZiSAY0itRJnrhbVFYXb/ggsz2VRD19YdByZGUT5NU3x/O2kmDCDWhgePBztryJYZTrKQ66rWr9y5PfqHE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7118
X-OriginatorOrg: intel.com
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTIyIGF0IDExOjM5ICswNTMwLCBKZWV2YW4gQiB3cm90ZToNCj4gVGhl
IGtlcm5lbCBlbmFibGVzIFBTUjIgRWFybHkgVHJhbnNwb3J0IG9ubHkgb24gZGlzcGxheSB2ZXJz
aW9uIDIwKywNCj4gYnV0IGlzX2V0X2NoZWNrX25lZWRlZCgpIGNoZWNrcyBvbmx5IHRoZSBzaW5r
LCBzbyB0aGUgdGVzdCBmYWlscyBvbg0KPiBvbGRlciBwbGF0Zm9ybXMgd2l0aCBhbiBFVCBjYXBh
YmxlIHBhbmVsLg0KPiANCj4gdjI6IERyb3AgdGhlIFBSIHNpbmsgY2hlY2ssIGVEUCBQYW5lbCBS
ZXBsYXkgcmVxdWlyZXMgRVQgKEpvdW5pKQ0KPiANCj4gRml4ZXM6IDVmZGQ3ZDgzNDYyOCAoInRl
c3RzL2ludGVsL2ttc19wc3IyX3NmOiBBZGQgY2hlY2tzIGZvciBlYXJseQ0KPiB0cmFuc3BvcnQi
KQ0KPiBTaWduZWQtb2ZmLWJ5OiBKZWV2YW4gQiA8amVldmFuLmJAaW50ZWwuY29tPg0KDQpSZXZp
ZXdlZC1ieTogSm91bmkgSMO2Z2FuZGVyIDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQoNCj4g
LS0tDQo+IMKgdGVzdHMvaW50ZWwva21zX3BzcjJfc2YuYyB8IDMgKystDQo+IMKgMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBh
L3Rlc3RzL2ludGVsL2ttc19wc3IyX3NmLmMgYi90ZXN0cy9pbnRlbC9rbXNfcHNyMl9zZi5jDQo+
IGluZGV4IDNmOWEwMmU0ZC4uODNmNTkwMjliIDEwMDY0NA0KPiAtLS0gYS90ZXN0cy9pbnRlbC9r
bXNfcHNyMl9zZi5jDQo+ICsrKyBiL3Rlc3RzL2ludGVsL2ttc19wc3IyX3NmLmMNCj4gQEAgLTI1
Miw3ICsyNTIsOCBAQCBzdGF0aWMgYm9vbCBpc19ldF9jaGVja19uZWVkZWQoZGF0YV90ICpkYXRh
KQ0KPiDCoAljYXNlIFBTUl9NT0RFXzI6DQo+IMKgCWNhc2UgUFNSX01PREVfMl9TRUxfRkVUQ0g6
DQo+IMKgCWNhc2UgUFNSX01PREVfMl9FVDoNCj4gLQkJcmV0dXJuIHBzcl9zaW5rX3N1cHBvcnQo
ZGF0YS0+ZHJtX2ZkLCBkYXRhLQ0KPiA+ZGVidWdmc19mZCwNCj4gKwkJcmV0dXJuIGludGVsX2Rp
c3BsYXlfdmVyKGRhdGEtPmRldmlkKSA+PSAyMCAmJg0KPiArCQnCoMKgwqDCoMKgwqAgcHNyX3Np
bmtfc3VwcG9ydChkYXRhLT5kcm1fZmQsIGRhdGEtDQo+ID5kZWJ1Z2ZzX2ZkLA0KPiDCoAkJCQkJ
UFNSX01PREVfMl9FVCwgZGF0YS0NCj4gPm91dHB1dCk7DQo+IMKgCWRlZmF1bHQ6DQo+IMKgCQlp
Z3RfYXNzZXJ0KGZhbHNlKTsNCg==
