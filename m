Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99778606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 19:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PXkhvete
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 517D410E699;
	Wed, 16 Dec 2026 19:53:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDC9110E558
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 19:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797450719; x=1828986719;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AxCUVpGc3AkamWePepohPeYpApI0Em+iB85Ab1l+psk=;
 b=PXkhvete95YsdUUO/yIOHlXJX5MBbi9Z8X5KFlIubpUwPpryLuzQJq84
 jBEWfRezwaauvvtTpQLVqz/m+144uKrpprmEIMaWq6ztoZNPqZWCwabBC
 t+BmFho8ZYstZO3PAGPsDUDbONU7RYYATAgrf/v5VcyrPDYnPrpRpfXJJ
 9pcpjSoXFX5RNvoCRtzhw7dwmpfepdkHoiuilMnBf3TsF4FAEBOG7PPG6
 6GWLN6kCxxL9LENB/FpUmY1u7Qc03Kyf684ppOzAkxuBqeNV9iP3QD0wh
 noExIkcyOh7qYByoCR9SdAp/uoNfKSZXir0BtD/VpQk5vuFkI3u6o/7ch Q==;
X-CSE-ConnectionGUID: A4X5vGGGTk2bCBUBhqYcMQ==
X-CSE-MsgGUID: LydCoTxmQ0WzQJOlU/Qkhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6502822"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6502822"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:51:59 -0800
X-CSE-ConnectionGUID: ypgt+jnISpycdnY9MK/0ww==
X-CSE-MsgGUID: BRfJpycJRGGcad3GxBanMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17226894"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:51:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 11:51:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 11:51:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 11:51:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I0q7rmeSz3okOfnCqF99GoP2BXN+ib98KtIbgzfYAJQGCSNqee/NRggkdaaydqNLz6GYa6lWlL8qIC+7bE4Ie/wPb4jSRhH9S18Gp3NeJQDXAP1cZWqEjgKKuvsZm6HPaM4f9cgQK1TOqILv5D3ZLlACy7AN7QAGY3bPLh6npliIp6LeXs48H2HZgsGExWjBQYZs+JiaLJfU17gmn1ITVM3c0NGi1V1eWoRfoO1YEV7Y8pU1YAKPAG2a0jIx/pUW/HKmGPCFUYG7jjwozOLkrKY36NvYvnc+oHultLhHmhNo43OH8eGm8HWtNUuDXntzF9fpu0XWUho24NOS0xPYRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AxCUVpGc3AkamWePepohPeYpApI0Em+iB85Ab1l+psk=;
 b=QZvpIXr40G8MJvLW8tXLXUe+b12c7wuozN5SZgMDuRrHx9UKMz12QxgDMTFR69N54O0TmNBlMv7gKsTiTcSrqv5YCfW9pMqp9SwiZoMbkeghBQchOSf5guJ3BEdz5Q4m6OvfOEauwqElWVa23D5e/8YrUiwaWL2huBZfdTx5gyaa9beSuGd3geLIFqxSX48L5FEwkeILFPN1YNXDdIhy5TiQAKtM+4RQLY3Oa4Gte+/JglgLQ29Y32xqY3f/gyN5mxlF6/Obp9buBr2scqzRtRF9tvsgSX0m1qmUCB87gQsvIPIU70Ubm6CLOZfJ1PaDjYKgqEFjc5/X1ftG2nbAGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH0PR11MB5395.namprd11.prod.outlook.com (2603:10b6:610:ba::6)
 by MW4PR11MB7029.namprd11.prod.outlook.com (2603:10b6:303:22e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:51:53 +0000
Received: from CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490]) by CH0PR11MB5395.namprd11.prod.outlook.com
 ([fe80::2e5f:eb:b663:a490%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 19:51:53 +0000
From: "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
To: "Kempczynski, Zbigniew" <zbigniew.kempczynski@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "Kempczynski, Zbigniew" <zbigniew.kempczynski@intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
Subject: RE: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Fix mem/file
 leakage in backed
Thread-Topic: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Fix mem/file
 leakage in backed
Thread-Index: AQHdjYnrNX8mR92Qr06Bs+kxXrcTubdgECCw
Date: Wed, 16 Dec 2026 19:51:52 +0000
Message-ID: <CH0PR11MB5395D58792EC82C73AE8ECC8E55E2@CH0PR11MB5395.namprd11.prod.outlook.com>
References: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
In-Reply-To: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR11MB5395:EE_|MW4PR11MB7029:EE_
x-ms-office365-filtering-correlation-id: fdc73a0b-9c89-40e5-6767-08df5bae083d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|1800799024|366016|376014|56012099006|11063799006|6133799003|38070700021|18002099003|22082099003|261026140227099003|261022075727099003|261022113327099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: afyYWxzjKSOdorbZaropZ1/PBdL4CwIuGpLSYPcPN7SNLNjzZdqwcnOp6r6DFvh1uhXCu4iIdIGpvddK4V/6R092YzNhJ/yJibmuedU4rWbEaZjt3pHsC5hmI9gQ3x8tya94oxTWMOlUnMlWSl7US8JdN21n9dksc+V8fC5bz7A8WEGvCBiIYhbTzRuoFsuFFAkucpYFu0qLmNfoTs0n4ekVeQw3e2mPq7k9S6hPR44gfEuhyZ7PCmOn8GY2j+ORpWQJSpFphZGxl9rfcvgD4LcKJXUh05N3o/Bhbs9hpVTziuvlH52QRWhb4rknO3/Gq7U2b/XTxPKXZnGDDCE2UlGOosTTe6YckQa7WQXg+O3fu7siDfRBClxd88ntnL+kW4jEJFoZ2TylZ/S7PEsm13KcnLpO761Sb3PAxc91dyHF7fqdJppnzsmVI2yGf34QUD4858mA3GL56SYN8HOBDVzSsPpIeuhY1LnvxyX9hov2EXdRMt9V9MsyKr5rLTHCPHJpw4w+GysIeYDAx4bmrgZNgkyg8so8d+BfbTba0pdbsuQt6nLgFvgzvddO69byT9ai66JoMGxn2yl9JtSPRxTAanxC7TFc9Zq/eqNoWwIQiNQgVDeNXQv+91cPQ3476NHv3dlPMueH7zI/k+cF8np762QMVukd2R2bYIr6CcAKwwxT91oXVZ91tB7IUZpSQj/EhH2bo8stWT218Gbk9Hppt2SmxPkVsVJdMKqPvpM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5395.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(6133799003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261022113327099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N2V5blpOWEoyQURTN0R2SkdTMHdPUy9SdnEvcTZ3bzBkaDNxRG11VHA4Z3NK?=
 =?utf-8?B?UVl0U1l4cFY1dTZoK2tRMXlUT0FMTkhKU09NNEJ0b09oMCtIdnFiYnJvckwx?=
 =?utf-8?B?c1pqSkh5RFhrOWNrYUtkblNWaEdhQ21TMHlXNThkbnRrYkRkZzE3WGRzQU8y?=
 =?utf-8?B?Nm5LR2R5Snd3NHQzTGpTYVNIekRTUlRJSlhVZDhTYTlpcy8zeVRBL1dSNjVY?=
 =?utf-8?B?N0lYT2ozOWhoSEFtVnIwUVZKTmNuWWUzc3dSeThvMHZodmhQVmd4SWJoNVdM?=
 =?utf-8?B?clEwSnQ3WDIza0VCQTVWazdGd0FQK3pGc2JPZml1N2FxY1dlRWZqdUZZL2FI?=
 =?utf-8?B?T3JPU09RK0xpTlJ2Z0JudGlYMjRIUWl6d1VXQ21CYzJoTmlla1pQL2dZcGRI?=
 =?utf-8?B?cGtpTU0zTnh6VWp1dlIzVDZUMXcrWmpodUZtdGhZU1VpK1BOZlR1eE15WUNF?=
 =?utf-8?B?Y1dyelZoMEdlOTNTck5uanoxdmhEWDJWbUVRWGd2TThxR0xhQmRoL0p5OVEw?=
 =?utf-8?B?YWcySVpRLzJKUU5vRFRYOUZYUGk4NDlMQmxmTVNHbWREb1p6OGpISmJvdkVa?=
 =?utf-8?B?N1N1WWZZN1BuOEZCK3dMVWpvQW5EeTNweVlnYkRxOGVJU25sUDcraTd5SHly?=
 =?utf-8?B?VWZjMnorOVNZOVdSSERFakc0N2hXVEJ2bHFLQ1BPMmdRb0VadW5Vbks0dzFL?=
 =?utf-8?B?OGM2RENCaFFPd3RSOXJRb1p3cnRjN2pFWGlIY1g5cHNQM01wRWdyRklUcWRH?=
 =?utf-8?B?S2VtVEs1bG5Fa21POFBUR1BvTGJXc0puZTZHakVFU1ljU2RkenZjVVh3UUIw?=
 =?utf-8?B?YjRpTlN5VXRRYjBPTHFCM1dtbTJIaUZqR2gvNjU3UVpYNWQ4RVpSczZFcXU1?=
 =?utf-8?B?SWVOa04zYVh3R21ZejYrV0xEaVE2QnFEUlEwS3FZWWhXMmhrVnhQVDJVNEVY?=
 =?utf-8?B?QUZWYUhIdnFROVJicEpqd3FBQXEvVWJ0TXk3VDZ1cWxWTTU3aklrSnVYa0ty?=
 =?utf-8?B?OFZMak1KMWtoWEFOMytjSUdVbWRoWlhWTU1jMVRiT1RGa3FyODRuWEZZcjQ5?=
 =?utf-8?B?REhleThWblhkTXM5TVRLczNmWlFnRlNJU2RmQy90aGRDSDNWWllOd1BjSU9Z?=
 =?utf-8?B?dVZMWGVLaXZHdC9QeERBa2tjdFFLanM2QUhGKzNtdUxxR2ZzNWZhc2lFVStw?=
 =?utf-8?B?K1FkYkJDOFVneDV1WTA2SC9NR3daQ1pidWZIV3BXQUtDYmJzK0hCUzlOdGYv?=
 =?utf-8?B?TTNIeDBaUEIxZlc2eEJMc2tuV1Mrc3VtWjZRMVY4eUhOZnhwcGVyeDFNeno4?=
 =?utf-8?B?M1dpemo5QnRMQ3VtaldqSllzMm9lQ3JDZlpLVVcvZnNBL1Z6bmRZUHJkYjNP?=
 =?utf-8?B?NHFFQ3pGaE5GZlIwb1k3ZWxCdzlCUFpXdndGWmJhdll6ODhQUWIyN05Ocjkz?=
 =?utf-8?B?U1lGMnY4UU4zM2lQRU1yNkZNR2xIRHZQVit1empyQlMzWktvdmN6amoxd0xY?=
 =?utf-8?B?ekRCUmdWbjljd21UeFdhK3NrREo2VFFDRmZKTzhQYlhCZ3NTdmg1UXAzWDVW?=
 =?utf-8?B?ajdsOW1XNmorcWxRYlF3Qkg0N3RPamJYNVhmemFmaFRhTzFjUFVpVjhCK0Zh?=
 =?utf-8?B?Ui9uejJZTVpXVlFIOGxVT3lCRlh4NEgyTGQ0MkdUZWxKRVNsdGFVSW9VMG5r?=
 =?utf-8?B?bDNlcWRWZU95MC81SGJqdERMZ0N1TzFjZ25GdTMzZUlXWG9keStiMHdjTWww?=
 =?utf-8?B?VnR1MnhSaTRyS2ZBQlI0WitDVDdmTTVFOU9UTVROL3VQODNqcWowZ3B3Yi83?=
 =?utf-8?B?L0ErMG4vWi9DRk1wTThqcUZkVlEvN1EvOHJIaDdpelJoOG1HT3BDMFpQYTRR?=
 =?utf-8?B?MWVubXVMMzVOWWVxQm5JUmFXZmUxRlZDNXVkbWV1MjdsQi9PWlNVTnNGWmZK?=
 =?utf-8?B?ampZUXRDMzBnUGdYbjFnZFI5bWsxL2ZFREpzaEFWVVZWdjE4czNyUEI3cmJn?=
 =?utf-8?B?ZFBvbWVJSFZSQUVUSG9IRjI4ZkNGN1BvbEdCM2M5b1AxeU5iRmQxRHg5anBB?=
 =?utf-8?B?L1BsSjJHUFN6RUh0YStsMlF3TWhFdkZpbkZDM0dQQVJIU043Q3JrTWNVd2RV?=
 =?utf-8?B?VUpqOUR2R0RCOFRLT3d5cU9TWkVzWUd2RnF4YzRLOWxqa3RLcllJRkZzaG5Y?=
 =?utf-8?B?K3FydDFFcUpVVFZRdjBUQkNFc1NoM0ZTK21OODREaFJnMlJqTlptZ0VkcXVv?=
 =?utf-8?B?ZU04Q1ZwK01FYmlWdTIwd2VVMzNpN3pSQ3dMVi95YlNJTnRIeW56a0pSbGp3?=
 =?utf-8?B?RTAvSFBzTU44b1k0N2JmTFJodGZHREppN0dXRVU4OVZoOUViaVBCZS9VYmFn?=
 =?utf-8?Q?m/0INHxttKHojUgskZMKXJXI2gtMi9qNnt8G3DrfMDNLe?=
x-ms-exchange-antispam-messagedata-1: oEbw1f8+kNYV9w==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f62abwnWEFix36NRbEXJz0jNzwYFbtF+laPdIcs6C4MJ4WmRX5cDmT3+xZ7YHjSOFnX4CPUzl0BTD6Y792UHhartdcg2DkXDUNXil4GVIAe1hNKq91MdPdx7Bio40qQaGe09uSfXjBAcuJgldUwYcdEwqBFTKSoD1ijw/aBxI/jyRt5xJD+JypBP98IUYy+HzIPUsRtWsCJaoCfvh+YgRItFfvQp6Lfnt9Kj+DK14/2UGV8NpqWfGatKieQZXFG78iXKHGTLGaLxBddf+o+i1XkQ+0mAV7l3mpivTDzNbYta5YCiSopbuSP/fbg0pGBabA903P1BFnmB0Wpwcjz8tA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5395.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdc73a0b-9c89-40e5-6767-08df5bae083d
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 19:51:52.9895 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Sfc4kEt+Y81euWvi5qUUdJ09E8WRRkFJww1hj6hc2tluWMTKWTeYBFBK4oubYZF3SHJhNpNwJxbtKnSTPiA6cCkaCceH8BO9oPaoCOtwgdA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7029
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCkZyb206IGlndC1kZXYgPGlndC1kZXYtYm91bmNl
c0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBaYmlnbmlldyBLZW1wY3p5xYRz
a2kNClNlbnQ6IFdlZG5lc2RheSwgRGVjZW1iZXIgMTYsIDIwMjYgMTA6MTcgQU0NClRvOiBpZ3Qt
ZGV2QGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KQ2M6IEtlbXBjenluc2tpLCBaYmlnbmlldyA8emJp
Z25pZXcua2VtcGN6eW5za2lAaW50ZWwuY29tPjsgQnJvc3QsIE1hdHRoZXcgPG1hdHRoZXcuYnJv
c3RAaW50ZWwuY29tPg0KU3ViamVjdDogW1BBVENIIGktZy10XSB0ZXN0cy9pbnRlbC94ZV9leGVj
X3N5c3RlbV9hbGxvY2F0b3I6IEZpeCBtZW0vZmlsZSBsZWFrYWdlIGluIGJhY2tlZA0KPiANCj4g
TGFjayBvZiB1bmxpbmtpbmcgdGVtcG9yYXJ5IGZpbGVzIGluIGNhc2Ugb2YgRklMRV9CQUNLRUQg
bGVhZHMNCj4gdG8gY29uc3VtZSBzeXN0ZW0gbWVtb3J5IGJlY2F1c2Ugc3VjaCBmaWxlcyBzdGF5
cyBpbiAvdG1wIGZvcmV2ZXIuDQo+IFNpbmdsZSBydW4gaXMgbm90IGEgcHJvYmxlbSwgYnV0IENJ
IHJ1biB3aGVyZSBtYW55IHRlc3RzIGFyZSBleGVjdXRlZA0KPiBtYXkgbGVmdCB0ZW1wb3Jhcnkg
ZmlsZXMgYW5kIGVhdCBtYW55IG1lZ2FieXRlcy4NCj4gDQo+IFVubGluayB0aGVzZSBmaWxlcyBh
bmQga2VlcCAvdG1wIGRpcmVjdG9yeSBjbGVhbi4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFpiaWdu
aWV3IEtlbXBjennFhHNraSA8emJpZ25pZXcua2VtcGN6eW5za2lAaW50ZWwuY29tPg0KPiBDYzog
TWF0dGhldyBCcm9zdCA8bWF0dGhldy5icm9zdEBpbnRlbC5jb20+DQo+IC0tLQ0KPiAgdGVzdHMv
aW50ZWwveGVfZXhlY19zeXN0ZW1fYWxsb2NhdG9yLmMgfCAyICsrDQo+ICAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvaW50ZWwveGVfZXhl
Y19zeXN0ZW1fYWxsb2NhdG9yLmMgYi90ZXN0cy9pbnRlbC94ZV9leGVjX3N5c3RlbV9hbGxvY2F0
b3IuYw0KPiBpbmRleCA1NWUwNmFhMmE5Li5jMGM5NTNmNjAwIDEwMDY0NA0KPiAtLS0gYS90ZXN0
cy9pbnRlbC94ZV9leGVjX3N5c3RlbV9hbGxvY2F0b3IuYw0KPiArKysgYi90ZXN0cy9pbnRlbC94
ZV9leGVjX3N5c3RlbV9hbGxvY2F0b3IuYw0KPiBAQCAtMTMxLDYgKzEzMSw3IEBAIHN0YXRpYyB2
b2lkIG9wZW5fc3luY19maWxlKHZvaWQpDQo+ICBzdGF0aWMgdm9pZCBjbG9zZV9zeW5jX2ZpbGUo
dm9pZCkNCj4gIHsNCj4gIAljbG9zZShzeW5jX2ZkKTsNCj4gKwl1bmxpbmsoc3luY19maWxlKTsN
Cg0KTklUOg0KRnJvbSB0aGUgbGltaXRlZCByZWFkaW5nIEkndmUgZG9uZSBvbiBta3N0ZW1wKCks
IGl0IGRlYmF0YWJseSAoaWYgdW5pbnR1aXRpdmVseSkgbWFrZXMgbW9yZQ0Kc2Vuc2UgdG8gYWRk
IHRoZSB1bmxpbmsgY2FsbCB0byB0aGUgb3Blbl9zeW5jX2ZpbGUoKSBmdW5jdGlvbiBpbnN0ZWFk
IG9mIGhlcmUsIGFzIGRvaW5nIHNvIHdvdWxkDQplbnN1cmUgdGhlIGZpbGUgaXMgY2xvc2VkIGlm
IHRoZSB0ZXN0IHByb2Nlc3MgZXhpdHMgcHJlbWF0dXJlbHkgZm9yIGFueSByZWFzb24uICBJdCdk
IGFsc28gYmUNCmFyZ3VhYmx5IG1vcmUgY29uc2lzdGVudCB3aXRoIHRoZSB1c2FnZSBpbiB0ZXN0
X2V4ZWMoKS4NCkhvd2V2ZXIsIEkgZG9uJ3QgdGhpbmsgdGhlIG9yZGVyIG9mIG9wZXJhdGlvbnMg
cmVhbGx5IG1hdHRlcnMgYWxsIHRvbyBtdWNoIGhlcmUsIHNvIGZlZWwgZnJlZSB0bw0KbGVhdmUg
aXQgdW5jaGFuZ2VkLg0KDQpXaXRoIHRoYXQgc2FpZDoNClJldmlld2VkLWJ5OiBKb25hdGhhbiBD
YXZpdHQgPGpvbmF0aGFuLmNhdml0dEBpbnRlbC5jb20+DQotSm9uYXRoYW4gQ2F2aXR0DQoNCj4g
IH0NCj4gIA0KPiAgc3RydWN0IHByb2Nlc3NfZGF0YSB7DQo+IEBAIC0xNjA4LDYgKzE2MDksNyBA
QCB0ZXN0X2V4ZWMoaW50IGZkLCBzdHJ1Y3QgZHJtX3hlX2VuZ2luZV9jbGFzc19pbnN0YW5jZSAq
ZWNpLA0KPiAgDQo+ICAJCQkJZmlsZV9mZCA9IG1rc3RlbXAobmFtZSk7DQo+ICAJCQkJcG9zaXhf
ZmFsbG9jYXRlKGZpbGVfZmQsIDAsIGJvX3NpemUpOw0KPiArCQkJCXVubGluayhuYW1lKTsNCj4g
IAkJCX0gZWxzZSB7DQo+ICAJCQkJbW1hcF9mbGFncyB8PSBNQVBfQU5PTllNT1VTOw0KPiAgCQkJ
fQ0KPiAtLSANCj4gMi40My4wDQo+IA0KPiANCg==
