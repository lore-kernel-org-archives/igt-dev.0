Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CE9606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OGZfeLal
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17DCC10E69C;
	Wed, 30 Dec 2026 10:19:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A45A610E056
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798625902; x=1830161902;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=8pM1KtbtDLSFdxy6g2LilTn7/6mWijfTdWu77lPRfNU=;
 b=OGZfeLal26QlyuvDgIPk/5iwXinyMjjqrGL4hLz1Daop+l/YPXTZ+sIf
 eSTV/y5TqQtfhVYvrsdTM1H7QWX62jnCJtMJ/k3aVA1unE3KiAuiujgs5
 TZRXVlBALC/obl3QziQYyTxQcmbvJkdUjPsOpMGySFfkwM6w3RV+GgPIn
 xJGPpOjR1dKomdaIIIQrG8FOoMzu3Ia/jX8/Xt0Kq82TMWPC0hKb+K/q0
 skKE9LjqqJxA4E3LrI15znYsRTOVqkXWAHc30CNUEdQOmGMafR4tcyDEQ
 QGVMkX5JSFUSrvoOgpxm64WMmSL00WX1nnFEbClddeGGKqLwNOjH9R1Ut g==;
X-CSE-ConnectionGUID: WqfekFKTRwKM/25dEzgHvA==
X-CSE-MsgGUID: M6WtAUYDQLO88f1XME3iYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7498788"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7498788"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:18:21 -0800
X-CSE-ConnectionGUID: k9RFl6GeRceNwO4DHVpwJA==
X-CSE-MsgGUID: o7j/887GS9S81MLtpHUPpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="17462212"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:18:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:18:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:18:20 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.35) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:18:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WkJANUdpCchn7xlNboAW1Pl3xZKcZ2nu6RHJAl9of4tX16Z3xiaDIDuhdUi+9VnFJ0U4cJlOR7ASwxKeIBVScyCUf4feHRCT6n2qfXHmdGpyyZjeam3PJPSRijwN9XC5L/W1tSXWiBzPJ8NbcgOh3eynsrSykfHQWkpBln+X2gxfsG5gZm4Bik4z4u/bpyiHQGLbwQ5bW+zk9gyJYP0AnxHMc/ECdK90ZuYZvTyilul6FBgGYSSzWKgsyxZBf//MueVnognaXOFwZ2tkBTCjV2CLtsTcZETeA1e/TIRhVUU9bo9Wsi5KaI6u09M87gfvyPZDKwPdu/KZPNVenkLloQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8pM1KtbtDLSFdxy6g2LilTn7/6mWijfTdWu77lPRfNU=;
 b=CBaRJ6lVVAQJnJO6hTso2Z4dqCZx1Ax+hdS0MvM4O4mnTYeAiG6S++qWPjptV2FVEJoBIqhTi2F+lJ8kzQ0AqhImJSjG/miDmmjvQZAucTdOKIwAdlfyqIMrWNvre3yjiKevQeVylZjZR6FdfHAyHrSX54KzVmBgqzH25QXLzwiBWlfZKDRGlQDBOSei8YJrk+Lj2NyEBn1IgaVWcCWjC93Gwou+Ce3aFtYYCSjTxmJDRlsGIYQW4075d6r8SjN6ZU6kvWqNZFa1hVAPtWkxY4edSqRUWGxmHSf7+zHNGHF3bIfB73fiIhw2+SSM5RxzEhmhQ74PaeabpuYGNwGjfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by FT1PR11MB233683.namprd11.prod.outlook.com (2603:10b6:170:3c::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 10:18:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:18:15 +0000
Date: Wed, 30 Dec 2026 11:18:10 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 6/9] tests/intel/xe_sriov_vgpu_profiles: Add
 VGPU profile provisioning test
Message-ID: <20261230101810.umanao3bbwxvenpr@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-7-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-7-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL0P290CA0014.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::8)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|FT1PR11MB233683:EE_
X-MS-Office365-Filtering-Correlation-Id: 3634a0ce-7df8-4a59-46cd-08df665e37a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 2K4g6DU2UYW5skra8gX8aHD0aLCoX+Joa48tl3yWjngtei5HAte7YrcJpUO0g2pooDHmLn7Rir5lGBUsLqQfBjEStrvazVf1RSDWPZk6Es+/ZC2VJEKsnPc18rF4TeWRzqrEhx2nmppQje2G36kEO5m/N+0z2OiYpdkdw4y0T8w+OQZ5LDtm4sDVgtHx/k4c/8a/OUkGvoXRs4oqby2VYZI05fnJ131zAD8WHMez2xwxCenK4RE0qqSu/cX/50gciwrKTFwaTy4eo0NeqNP1YoFKLDywBa4TFPmJrUirnLiov0pDcWXqyeadXSe7LUX7mOckt/yh+RihmHHk65yYYxt0RDMmhWnaTG0r536SU5BB09wn7VMMJqG2ckDapyes1u2rz4zqDFa0vc3qX5+79iyNNKDbCOmrSpf8lK1IBvNFwyNUsoJlKFkh+dPA1K0j2zyZQUBlRUfwowNA+FRxzUXiQqN737WhtKjhhcbc6/RReh0JIGCJtVxrikq11Ljy7K+eWntniMstaTJ+pD/kzOXjvGL0gAY7ttpQcyOOOne6/eFknWiT3DBru58rUANe24DZZZMkYzpXDgMiPPaHFnAWAQG6RZqetxIBlMEbySkfNq8BYTu89/UokdWI+QQzFbUBRuANyREUrj9shWLqCPFUQzmXhvf5NKgXBKVkOYI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cXNER2d3RmJvenAwWVhua1JvdWdVZEZuQW85RmdINHhYZnc3T0pJR0k5clFC?=
 =?utf-8?B?WkRqeld5MEQ2dG80K1B5Y2Z3VzJQa0ZRMTNVMGVnVis5VS80OHl6QW55NWNh?=
 =?utf-8?B?dmloTmdkcm1XREozVDJZWUEwZFZQT1hMYUNadGpzZkVGZGZlZTJpaEdGdFkw?=
 =?utf-8?B?L1l5NWN6NVRDRVIxQTNqZlhFeDB1QXM3Znd4NmZxbXFkWHV3cFJKbVVNQ2dY?=
 =?utf-8?B?WEJaK1Nwck5veWF6eWxuU20zZ1BrUVhMdmNHcC9XMktNaWZRdDIxZ2toSnJ4?=
 =?utf-8?B?Z0tSNHlHbjRTSXNrdFlyeW9tTEZaZ2lIelkzSkxkQ2I2Ui9QNXNBMHJ5SCty?=
 =?utf-8?B?MG04MDIwTEtoZDgrdlExY3J6T3VaWXdTZ0VwellEWHZZQXZrYlFIampDNUE5?=
 =?utf-8?B?SG53ZGczbjhnczMxTm5TbkNKeFhySjdxbzNLVlBkOHpBN25Gc3lPQU1GTWFl?=
 =?utf-8?B?M3J4NkRyaHBhcTVvTkk1M2ZVTkNQT0dTeExZTUwrV0paVEI0N0RJZWZ0Vitx?=
 =?utf-8?B?YW1FZ1lFRzVjRXhJZFNJR3VPbWZYS1dXVEFjRGZxQlkzU1BRRUtZU001TW1n?=
 =?utf-8?B?cWxiK3hmRVpQdUM3NmdMcVBheWQ1RlJNNC9VekZUQzRocWZTRnpmYkRLMjE1?=
 =?utf-8?B?RExYYThRWjdEaC9ZalZuYXRHdW43OE9lMm56bHlnTnBtRWVUa0xtS0VCOGxV?=
 =?utf-8?B?cFd5MUZERmVwUys3UDNJWmc4UncwRXQ1eXV0cHkrNlQzbjFLQ3F4NkNjTUlL?=
 =?utf-8?B?NHBWTzYvNDZ5eVp1RDRhZ2V5cGpUN0RPNFhzNW45VFQ2RUVIU2hFaXJQVHZq?=
 =?utf-8?B?clJ3UkZOSTNmcVhFVkZKbkFrRHh3YXFYN056eWFTa2N3Qkx1OWE0OVRjdEp1?=
 =?utf-8?B?UjB5TWdTVjBQcFEvTndJRlFDcmorazQ5MFdzTHpLWkgxRU5rUEI3bTNhd3E0?=
 =?utf-8?B?N0g4UzdFa0taZlluS05sT2Z6Z3E5MWdjSEs3TDk0TFJ4ZVVTVkdsSjhqVGpx?=
 =?utf-8?B?aUlpcGxHc2dxRkJGMXJ2c3hWVkZZNUo3TGY1VUdaWUEyZCtyam9GR1JjMWJh?=
 =?utf-8?B?TEN4WkRpZkQ1aUNMbWJqYnRRZTBNdkNjNmNid1pIRjErNEMzVUlsRm9FRVRq?=
 =?utf-8?B?elJDMGNPVUhKL0VMc0hLNnlSZUc4aGh6KzNJWUs1S2N5T1lVWlhnZXQ1aUY3?=
 =?utf-8?B?SGpPdHl6MEloeU4rZTlqbzdKNmVNYjg0WE1aY1llVkhOYWFnVklYSlQ2anE1?=
 =?utf-8?B?M1ZCODhsbW1XL1FFMFR2RHVuQ015R3lRRHpnaW5FQzBnMHZ0Y0lod2RKTjRC?=
 =?utf-8?B?L1V2RkVuOERtNzVwVG1kMkRqOTJDZlRuVDBheCtCYTJYTk9sbHhKOTBVOHJB?=
 =?utf-8?B?dW1waDNjZm0xNzc2SUt5djVoajF0cWtVM3VlVVpMK1crQnVuZGlldG5RVksy?=
 =?utf-8?B?VWs4UGVIOUVidGxldHJGZ1o2UWQzQlJFQkJTcGVkamQ0Zm9rdjdLY0dya3RL?=
 =?utf-8?B?QVAyNWx2SmtlenFTYWhzczdzY3NtOTIxc1ZQR3IxQU9TK2pia3lEYTRBUTFq?=
 =?utf-8?B?ZjRXUTRNd1JwZDNHOEJlUkJlUTVQWDJKUFBVaXJ4dDR6QmhMTm4rMjNoR2JB?=
 =?utf-8?B?NFprcHdLdmZJM0o3L0crdE0wV0wvenR3RDN3YllPbEEyVVNKcElteXhJbFJx?=
 =?utf-8?B?bDZscmxxcGNaS2RIN2JUWUU4d1poMk9CUFFuenAzMGdYY0RiNXYwZ2w1WXRi?=
 =?utf-8?B?K25kdlBsSWhEVGVISkR5V016TjgxZ1pIK0hucnZXcFR2WmdvTGg2T25EZVlG?=
 =?utf-8?B?bFhRaFA2UnVxejllR0EyaHBneHdIUlZEbWdHcE5hdlRaNmowMndETlNLNXlC?=
 =?utf-8?B?S1A5bFEwT3N4ZVRCQ3RtVUltckpXNXNOQlVMOXV4QU9RUHV3dXZ6VndkbWNJ?=
 =?utf-8?B?OUc3R2c5clBFRzJLYTdIcFF0NFY2NVJFaUlyK3M1TTV6TG5nNmRna3dkTDd3?=
 =?utf-8?B?bGNyS2pCeWZUUGp0dVlHYmUvaFRGVVhobEFENTkyQTkvRDZjNGNrWE1LNGdZ?=
 =?utf-8?B?cFlrRDNOZGdCTGh5eG5UeHJNdElNOFNESWZrTU1xRXVzcGRiZkFxMU5TT0k0?=
 =?utf-8?B?eVE2WlZGMkRCUENwWnhBRjRQc3pyWkJ6b2NMVkxVUkF0V0YvdkVaWFpGYlkx?=
 =?utf-8?B?eXhydnk5YVdvdFM0Nm1yL3hnaDA4aGwrZGQ5T1VIRVVMN1N1bHBTaEFOZURZ?=
 =?utf-8?B?QnpRYjdYNm9OdU0vWW8wQXJoTkFPVitFaDNFanFvSHhGeDhYajI5TmhCejJN?=
 =?utf-8?B?U0dGaEtEK1hzTTROUmRqN01CTmpJdEpMKzV3NENpbHo5NzQvYy9BOWxuVzZr?=
 =?utf-8?Q?J35R/5DhSVOQblHw=3D?=
X-Exchange-RoutingPolicyChecked: QKAyIR5+lPtRgO7vhWwIQPoUJHAkrHcukpGbgDpYaXbI2Q6dETLKgUrSWGVothc5tZFGNvNrT3qYdj+BM9boCtqTGHJNKDqL/tSex4N2mpfSZXmIMTjqci2LnAgNbgLylzXbIHQlHaGIR74QQOXDUdDIYVFYMsEb57Q7ZfKm2jtkBXVYYVK4xnAATv/DLlutRVHQyUxKJhr7rw5B8elCET7kcqlsR2Qevd7UUyqZXsDySwmGueJYW2R3Nelq9oMbKQ/hHGahSQ9ss9a4l8E38CEEdM4agnyO9RovjEHlISTMujrmzGBQyUf8i8aZOcebUpCrpxHgXGtloKiSyD5dHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3634a0ce-7df8-4a59-46cd-08df665e37a7
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:18:15.7480 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mNzUGvnxt9uc1Xkvv6cA9CcOaPXigscF0h9V08NESsJAZXMvJt2NaV20hQtqrjZD8RbxecEVWUzbjZAcuTiCixSiJS2uN9Q/FnFPuGf5QrM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB233683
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:16 +0100]:
> Add a test that selects a VGPU profile using the provisioning_mode
> attribute and verifies that the VFs are enabled and provisioned as
> defined by the profile: the number of VFs, contexts, doorbells, GGTT and
> VRAM sizes, and the execution quantum, preemption timeout and scheduling
> priority of the VFs and of the PF. After VFs are disabled the test
> verifies that the resources are released, the PF and VFs scheduling
> parameters are back to defaults, the mode is back to auto, and that the
> profile is still available.
> 
> The profile sizes are not hardcoded but derived from what the
> auto-provisioning assigns to each VF, to be valid on any platform, also
> with many tiles. The test is run for 1 VF, for all the VFs and for a
> random number of VFs in between, and for each number of VFs with
> --extended. Profiles for more than 1 VF also use non-default scheduling
> parameters, including the high PF priority.
> 
> Add also a test that probes the VF provisioned using a profile, and
> compares the resources that it reports with the ones from the profile.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Compute VRAM from the smallest per-tile quota times the tile count
>     (Piotr)
>   - Set PF priority to high in the distinct profile; always check doorbells
>   - Check VF EQ/PT and priority after release
>   - Add provision-profile-vf-probe (Piotr)
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 311 ++++++++++++++++++++++++++-
>  1 file changed, 310 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index 4907fadc2..ab424c6ad 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -822,7 +822,285 @@ static void import_profiles_limit(int pf)
>  	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
>  }
>  
> -int igt_main()
> +struct vgpu_sizes {
> +	uint64_t ggtt;
> +	uint64_t vram;
> +	uint32_t ctxs;
> +	uint32_t dbs;
> +};
> +
> +/*
> + * Profile sizes that are valid on any platform: take what the auto-provisioning
> + * gives to each of @num_vfs VFs.
> + */
> +static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *sizes)
> +{
> +	uint64_t vram_tile = 0;
> +	unsigned int gt;
> +
> +	restore_defaults(pf);
> +	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
> +
> +	igt_sriov_enable_vfs(pf, num_vfs);
> +	xe_for_each_gt(pf, gt) {
> +		uint64_t q;
> +
> +		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_CONTEXTS, 1, gt);
> +		sizes->ctxs = min_t(uint64_t, sizes->ctxs, q);
> +		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_DOORBELLS, 1, gt);
> +		sizes->dbs = min_t(uint64_t, sizes->dbs, q);
> +
> +		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_GGTT, gt)) {
> +			q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_GGTT, 1, gt);
> +			sizes->ggtt = sizes->ggtt ? min(sizes->ggtt, q) : q;
> +		}
> +		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_LMEM, gt)) {
> +			q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_LMEM, 1, gt);
> +			vram_tile = vram_tile ? min(vram_tile, q) : q;
> +		}
> +	}
> +	/*
> +	 * The driver splits the profile VRAM size evenly between tiles, but the
> +	 * auto-provisioning doesn't give the same to each of them, as the PF uses
> +	 * more on some tiles. Use the smallest quota, which is also aligned.
> +	 */
> +	sizes->vram = vram_tile * xe_tiles_count(pf);
> +	igt_sriov_disable_vfs(pf);
> +	restore_defaults(pf);

nit: restore_defaults() already disables VFs.

Also, I think finding the sizes only needs VFs disabled and the auto mode,
the auto-provisioning doesn't depend on the imported profiles. So maybe
there's no need to delete the profiles here? Then the callers wouldn't need
to care about the order of init_provision_def() and imports.

> +
> +	igt_debug("%u VFs: ggtt=%" PRIu64 " vram=%" PRIu64 " ctxs=%u dbs=%u\n",
> +		  num_vfs, sizes->ggtt, sizes->vram, sizes->ctxs, sizes->dbs);
> +	igt_require(sizes->ggtt && sizes->ctxs);
> +}
> +
> +static void init_provision_def(int pf, struct xe_vgpu_profile_def *def, const char *name,
> +			       unsigned int num_vfs, bool distinct_pf_and_prio)
> +{
> +	struct vgpu_sizes sizes;
> +
> +	get_valid_sizes(pf, num_vfs, &sizes);
> +	init_def(def, name, num_vfs);
> +	def->vf.ggtt_size = sizes.ggtt;
> +	def->vf.vram_size = sizes.vram;
> +	def->vf.num_ctxs = sizes.ctxs;
> +	def->vf.num_dbs = sizes.dbs;
> +	if (distinct_pf_and_prio) {
> +		def->pf.eq = 20;
> +		def->pf.pt = 20000;
> +		def->vf.eq = 10;
> +		def->vf.pt = 10000;
> +		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_NORMAL;
> +		/* only the PF can use the high priority, and it is applied after the VFs */
> +		def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH;
> +	}
> +}
> +
> +static void import_def(int pf, const struct xe_vgpu_profile_def *defs, unsigned int n)
> +{
> +	struct xe_vgpu_blob blob;
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < n; i++)
> +		xe_vgpu_blob_add_profile(&blob, &defs[i]);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +static void assert_sched_priority(int pf, unsigned int vf_num, enum xe_sriov_sched_priority want)
> +{
> +	unsigned int mask;
> +
> +	if (!xe_sriov_admin_is_present(pf))
> +		return;
> +
> +	igt_assert_eq(xe_sriov_admin_get_sched_priority(pf, vf_num, &mask), want);
> +}
> +
> +static void assert_quota(int pf, enum xe_sriov_shared_res res, unsigned int vf,
> +			 unsigned int gt, uint64_t expected)
> +{
> +	igt_assert_eq_u64(xe_sriov_pf_get_provisioned_quota(pf, res, vf, gt), expected);
> +}
> +
> +/* the quota of the shared resource that VF gets when the profile is applied */
> +static uint64_t profile_quota(int pf, const struct xe_vgpu_profile_def *def,
> +			      enum xe_sriov_shared_res res)
> +{
> +	switch (res) {
> +	case XE_SRIOV_SHARED_RES_CONTEXTS:
> +		return def->vf.num_ctxs;
> +	case XE_SRIOV_SHARED_RES_DOORBELLS:
> +		return def->vf.num_dbs;
> +	case XE_SRIOV_SHARED_RES_GGTT:
> +		return def->vf.ggtt_size;
> +	case XE_SRIOV_SHARED_RES_LMEM:
> +		/*
> +		 * The profile VRAM size is the total size, split between tiles.
> +		 * The driver rounds it up to the multiple of the number of tiles
> +		 * and the LMTT alignment, so this relies on sizes taken from the
> +		 * quotas that are already aligned, see get_valid_sizes().
> +		 */
> +		return def->vf.vram_size / xe_tiles_count(pf);
> +	}
> +
> +	igt_assert(0);
> +	return 0;
> +}
> +
> +static void assert_profile_applied(int pf, const struct xe_vgpu_profile_def *def)
> +{
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), def->num_vfs);
> +	assert_mode(pf, def->name);
> +
> +	xe_for_each_gt(pf, gt) {
> +		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), def->pf.eq);
> +		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), def->pf.pt);
> +	}
> +	assert_sched_priority(pf, 0, def->pf.priority);
> +
> +	for_each_sriov_enabled_vf(pf, vf) {
> +		xe_for_each_gt(pf, gt) {
> +			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +				assert_quota(pf, res, vf, gt, profile_quota(pf, def, res));
> +			}
> +			igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, vf, gt), def->vf.eq);
> +			igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, vf, gt), def->vf.pt);
> +		}
> +		assert_sched_priority(pf, vf, def->vf.priority);
> +	}
> +}
> +
> +static void assert_profile_released(int pf, const struct xe_vgpu_profile_def *def)
> +{
> +	struct xe_sriov_provisioned_range *ranges;
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	/* VGPU profiles are kept, only VFs configuration goes away */
> +	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, def->name));
> +
> +	xe_for_each_gt(pf, gt) {
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt,
> +									    &ranges, 0), 0);
> +		}
> +		/* PF scheduling parameters are back to defaults */
> +		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), 0);
> +		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), 0);
> +	}
> +	assert_sched_priority(pf, 0, XE_SRIOV_SCHED_PRIORITY_LOW);
> +
> +	/* and so are the VFs ones */
> +	for (unsigned int vf = 1; vf <= def->num_vfs; vf++) {
> +		xe_for_each_gt(pf, gt) {
> +			igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, vf, gt), 0);
> +			igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, vf, gt), 0);
> +		}
> +		assert_sched_priority(pf, vf, XE_SRIOV_SCHED_PRIORITY_LOW);
> +	}
> +}
> +
> +/**
> + * SUBTEST: provision-profile
> + * Description: Verify that selecting a VGPU profile enables VFs provisioned
> + *		as defined by the profile, and that disabling VFs releases them
> + */
> +static void provision_profile(int pf, unsigned int num_vfs)
> +{
> +	struct xe_vgpu_profile_def def;
> +	char name[XE_VGPU_KLV_NAME_MAX_CHARS + 1];
> +
> +	reset_state(pf);
> +
> +	snprintf(name, sizeof(name), "igt_vgpu_%u", num_vfs);
> +	/* profiles for many VFs also use non-default PF and VFs scheduling parameters */
> +	init_provision_def(pf, &def, name, num_vfs, num_vfs > 1);
> +	import_def(pf, &def, 1);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, def.name);
> +	assert_profile_applied(pf, &def);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &def);
> +}
> +
> +/**
> + * SUBTEST: provision-profile-vf-probe
> + * Description: Verify that VF provisioned using a VGPU profile can be probed
> + *		by the driver, and that it sees the resources defined by the profile
> + */
> +static void profile_vf_probe(int pf)
> +{
> +	struct xe_vgpu_profile_def def;
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +	int vf_fd, fails = 0;
> +
> +	reset_state(pf);
> +
> +	init_provision_def(pf, &def, "igt_vgpu_probe", 1, true);
> +	import_def(pf, &def, 1);
> +	xe_sriov_pf_provisioning_mode_set(pf, def.name);
> +	assert_profile_applied(pf, &def);
> +
> +	/* VFs can be bound only if autoprobe is enabled, but that is not needed in other tests */
> +	igt_sriov_enable_driver_autoprobe(pf);
> +	igt_sriov_bind_vf_drm_driver(pf, 1);
> +	vf_fd = igt_sriov_open_vf_drm_device(pf, 1);
> +	igt_assert_fd(vf_fd);
> +
> +	xe_for_each_gt(pf, gt) {
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +			uint64_t queried = xe_sriov_vf_debugfs_get_selfconfig(vf_fd, res, gt);

xe_sriov_vf_debugfs_get_selfconfig() asserts on failure, so I think it would
be better to use __xe_sriov_vf_debugfs_get_selfconfig() here and count an
error as a mismatch. Otherwise the cleanup below is skipped: autoprobe stays
enabled, as reset_state() doesn't touch it, and the VF fd stays open, which
per your comment below would block disabling VFs. Both could affect the
following subtests.

> +			uint64_t expected = profile_quota(pf, &def, res);
> +
> +			if (igt_debug_on_f(queried != expected,
> +					   "%s selfconfig %" PRIu64 " expected %" PRIu64 " on gt%u\n",
> +					   xe_sriov_shared_res_to_string(res), queried,
> +					   expected, gt))
> +				fails++;
> +		}
> +	}
> +
> +	/* the open VF would block disabling VFs, so check the results later */
> +	close(vf_fd);

igt_sriov_open_vf_drm_device() does xe_device_get() for Xe, so please use
drm_close_driver(), otherwise the entry stays in the xe_device cache for
that fd number.

Thanks,
Piotr

> +	igt_sriov_disable_vfs(pf);
> +	igt_sriov_disable_driver_autoprobe(pf);
> +	igt_fail_on_f(fails, "VF selfconfig doesn't match the VGPU profile\n");
> +	assert_profile_released(pf, &def);
> +}
> +
> +static bool extended_scope;
> +
> +static int opts_handler(int opt, int opt_index, void *data)
> +{
> +	switch (opt) {
> +	case 'e':
> +		extended_scope = true;
> +		break;
> +	default:
> +		return IGT_OPT_HANDLER_ERROR;
> +	}
> +
> +	return IGT_OPT_HANDLER_SUCCESS;
> +}
> +
> +static const struct option long_opts[] = {
> +	{ .name = "extended", .has_arg = false, .val = 'e', },
> +	{}
> +};
> +
> +static const char help_str[] =
> +	"  --extended\tRun the extended test scope\n";
> +
> +int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  {
>  	struct igt_sysfs_choice choice;
>  	bool autoprobe;
> @@ -921,6 +1199,37 @@ int igt_main()
>  	igt_subtest("import-profiles-limit")
>  		import_profiles_limit(pf);
>  
> +	igt_describe("Verify that selecting a VGPU profile enables VFs provisioned as defined by the "
> +		     "profile, and that disabling VFs releases them");
> +	igt_subtest_with_dynamic("provision-profile") {
> +		unsigned int total_vfs = igt_sriov_get_total_vfs(pf);
> +
> +		if (extended_scope) {
> +			for_each_sriov_num_vfs(pf, num_vfs)
> +				igt_dynamic_f("numvfs-%u", num_vfs)
> +					provision_profile(pf, num_vfs);
> +		} else {
> +			/* the smallest and the biggest number of VFs, and one in between */
> +			igt_dynamic("numvfs-1")
> +				provision_profile(pf, 1);
> +
> +			if (total_vfs > 1)
> +				igt_dynamic("numvfs-all")
> +					provision_profile(pf, total_vfs);
> +
> +			for_random_sriov_vf_in_range(pf, 2, total_vfs - 1, num_vfs)
> +				igt_dynamic("numvfs-random") {
> +					igt_debug("numvfs=%u\n", num_vfs);
> +					provision_profile(pf, num_vfs);
> +				}
> +		}
> +	}
> +
> +	igt_describe("Verify that VF provisioned using a VGPU profile can be probed by the driver, "
> +		     "and that it sees the resources defined by the profile");
> +	igt_subtest("provision-profile-vf-probe")
> +		profile_vf_probe(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
