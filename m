Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B2F606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TFhtTGfk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C03310E545;
	Mon, 28 Dec 2026 14:20:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6674C10E171
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798467528; x=1830003528;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=DiGLr/e9k52jGyeFzWB+nkpKbjoYowxJ+wMw77gR1fM=;
 b=TFhtTGfk1VcnhRA64MKnTqU65ZNZW9oiETJbSoEmrMtHsUBS4kPR2J6g
 qZ+DH6P6CVaOSsp+cu4BK/FU6VNvnmWK5akMmFy6JQCbFoTk7VR9lp+23
 6Xugw9ojnqG/NXMQ5WWOaDWWK6ru/JQVQh77Z+UetLBoBEBbl2c2HevS/
 Kjv4pNVJaWFAiCHQhe7m86P0Ta6tRGfW2MRIPZZLlM+mmA+kK08x1gh3F
 d855LgsK68dQabKGBc3bMgJ1I5s3mKbrZuYmlFVH5O0yZjSDi7JjHkk+i
 O8203Shm8uEE2CjTob0HyqIyPuCzDZlDlej1owfphRAlJ6IuAszjJfFVq A==;
X-CSE-ConnectionGUID: o0LLYRYsQ7GW3TaJzaXrAw==
X-CSE-MsgGUID: 8i1feoSCQjCNbBBziSMB4A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2153160"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="2153160"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:18:47 -0800
X-CSE-ConnectionGUID: RTB77pSfRou4dIPSa/Jm/g==
X-CSE-MsgGUID: F/WrfSfkQ9ahJ76kjaszZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20521453"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:18:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:18:46 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:18:46 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:18:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CcLI8EBEGbO67SeKPwdle3hSR+csFUNOWuuzmjTKYW3g6Lu8bDB3qf9m/ksaSAtCQLFmPNXHtoooLdEau+1Mbbnfk4ZkM1iIwtT7D1OYJQCQWbinhQmSI1KcN9K+pC8GTy5EvPNa0iA4wgCd7WM2t9SMRibIEoKtPmZFpe+/mMgmWr65LAnvHM++8JfOvVROGRKtvmi6pdKg6CmXi6oz/PuU5DjwfTAXdmRLaisSup+Fx/x9fdXR+yOjaJq3kPUXS/OgsmKmIdrlHkW9IU2uM0NWPa8Q+/mdvdjDCH1c/G++VMWCKkIODz4EWhoAUhDJIO57wBoM114cCF5iuHcarg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=voDdbCQcH9zkoNIoowgN9r58Ty7MQyWWug4qExB0eAA=;
 b=G8zula/MuMhZHRnTeHovDgIHYpQ3FyR93u36Y04CV2WL/gft7asXAlCluaVof9qrHKs9EOjHFsVKtmKZXHt+JtI+w/HkCTerV9EuMBp70oxivR+z23yJo4YQn8yxf7Y+XAyo4MIHLHh+ubxe1Q8kjKE8+jScCvHRXi9x1zZ1ExwCmLFtHicSIOZJG26kio6tl5Tu/h1CVL1jHqyPIJqz31o6eZvoMObW8to9bfn/UqRsbiT3NjceEVmf2kQO29aBb1cskaB9sKKWbbsHaSeh6syyCwD8FT+3VzQk8Zod0Ad9eH4I1X2DVwmb8IgkXjAAMOZ+HZIbcQl8cC6wlitCfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB8150.namprd11.prod.outlook.com (2603:10b6:208:44c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:18:43 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:18:43 +0000
Date: Mon, 28 Dec 2026 15:18:38 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 2/9] lib/xe/xe_sriov_vgpu_blob: Add VGPU profiles
 blob builder
Message-ID: <20261228141838.rtf6h4v5u5sfbmjd@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-3-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-3-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: LO4P123CA0013.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:150::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB8150:EE_
X-MS-Office365-Filtering-Correlation-Id: 677857b8-078e-4205-e4b4-08df64ed7a1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|261026121527099003|261026130827099003|10067099003|261021121427099003|261022105027099003|261022115727099003|261022075727099003|261022113327099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261009223027099003|261102123227099003|261026135527099003|261026140227099003|261028144727099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 0JAAtnwULGcHUXzVQRJcyARDRSnKYpGhg5cxMWl1uwft9uuSQWqwx/VdSvfcwtNhibDUvh9PPzPxVljX8XgMLF3Hbi14bJEVyLV7wjJV5EH2LBK0OAUUJeyM9mlM9lFdERxEZCRVhm+TAmp/suwGv3D6jYwC0FMDN5Iv3SmLmE86C6HHXdG8YqZD0ZWTrstTTmSb0vIl1FpJ49oqYXvPhsmDI7omEKBmioowQtXuXKNd165zQnBQ+iNDOqcMIVWS6b0XvObg0bQxJ/ii3+TSP6txc7QX7ipkiZ0r8gUBQRGh5uSiAC9atqpWFk+VHHovBd7wH+HGPAqiEx1jtuvpnfPduTiV3KbDS1VlBy+pTAlEQwX2bDOiPMyKWVJVKJ5b2SSaBtT6E8nTlYCkTG4RZUHRvx2z3ln30eFjhjKlZjLfV401BuTGXg6dz5oXheR3SCJCtFIRHcQIXarNrCFUdIRlVEW1bThIRzd4t9cjPTlxBfxzAFwCioelUvWSoeRg2NELIm4nBu2fW0Wto63KSwg2ruThMdWHFLSMwusb+6FCfO44EWfOxBc9uxQESMrcwDoqOncwMXAX4CITz5WKxhZoEplOS6m9tCsumt7H0lYYZqTXkI5NgLdhigC5w/Q7GjeUTqtJS5OoQtNahuIfpX1+yLijvzMgU/WH63o0mgs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(261026121527099003)(261026130827099003)(10067099003)(261021121427099003)(261022105027099003)(261022115727099003)(261022075727099003)(261022113327099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026135527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2xKejJjRFdPczA2OTVDeUtBOUd5WTFwTXkxc1RjY1dya2o1MkROL2lvVWxj?=
 =?utf-8?B?ZzBmZ0J5UUI3YUpwb2FXcGc5VVVKdGIrUXBBcmRuVVJBMmhzY0xnaTI4ZmRt?=
 =?utf-8?B?VGthR214VFZXMkZldDRLZWJ3RUxjOUdrZzlCM1ZuSEZ6TS9TSHJEVjROVUM5?=
 =?utf-8?B?MDkrb2JQb0YwUStwTThZbFBuK0x0V1VFSnFPSnRkcUJzc3lHSzAzbGp0OG5l?=
 =?utf-8?B?NjhoWVFJa3hpK0dmTWVnK055SEw1eVZNam15TmdLWEh1NXZIdXU2NXNGQWRa?=
 =?utf-8?B?WU9hRFZ2V2tDaUVmVzhpVmtxQUNueXFPK3RCQWU1aEl0TkZXSjBhYjBKVDNG?=
 =?utf-8?B?N3pKNFhSc1pxNXJ0V3M3TmwzMTJIZkRxV0R4clR0cWsrVGpwcnQ1RlBrd1Fl?=
 =?utf-8?B?dW0zeHplZEdzYjVJWVEyc1RHZjZwbnRjRmJ2Q0ZLU0RkYmN6MHE4WkNONzFF?=
 =?utf-8?B?OTIzTllZeFo1akxzNTR0bGMxRGtBRTJaRlppemFSdkJLVE9sUm92MTRVd3hM?=
 =?utf-8?B?SWlkOFRHRzhiSlJhZkdzT0R6MGlESm9vL25sRENEK1p5SHVSL1pOdjVDWDlw?=
 =?utf-8?B?R2FTL1Qyd3k5eSt3cUdMamUyWUN3OEZvUDFXejNucGdTNUJBQlF4R3llSWxn?=
 =?utf-8?B?Mlp5L2xZTm45dDFJRXNGVXRjRGxxTVRHd3FIenlOQ1VqL3dvRFZqLytxbDha?=
 =?utf-8?B?UXdIOGt6Rkc3UXVzQnVtQlduYjRGTzJ2R0p1NW5YSVYyZVd6T0ZnNFBBQ0Zu?=
 =?utf-8?B?MTh6N1pHZkxqbEt5QmFSVVpja1VpUENGRklXbHZ5cE1uYm1GbHY2aDgzQ0Ji?=
 =?utf-8?B?cmozZGFjNDdNWTA4SE85YXB1MEQ4VnRBdEhVZzZZQ2l0TTkveUEySURjV0R5?=
 =?utf-8?B?TFpENndRcENzNlBSSXVOTFk1Z3BtWkRNMDMyN0lyWDgzYTFaOUE2SHRUT29I?=
 =?utf-8?B?MHdQbGxmZjBsSGY1OXFrUTlHemdlOUlEdTdGcER6K21FaHduL0dhMWdMMHZh?=
 =?utf-8?B?YXl5T01BbFI5RHRsTkRRbTR0SmpscXhLTTVlc2xsNENuSmoxRjkrK3BwYjky?=
 =?utf-8?B?OTQwcCtiYVhUamN4ejNPVndwd1NINzhXbGkyVnN0U2JONjRCeEdJcVBLQ3lt?=
 =?utf-8?B?aVk4OVdjb1RMTk1YdmdpdEhyVlkrWHkvSGo4Rnlrb3RnQUZrWWlDQUVIQnUz?=
 =?utf-8?B?bHBZRGl0aFRQWXFlZzY5dTNodTlyRGNQU0htUFRRN0FSWlUvT1lBenZRMVY4?=
 =?utf-8?B?VW9EaVFpSmMzWWFYYTkwTGJOUDIzQzJ1cUZPVWliM1lEeEd6YVVLWWF5Y00r?=
 =?utf-8?B?dHpjTVI4TklJbU9Zajl6S2wxWUo5SXZnOUtoMXB5elpKV1dtL1ArV1creFV2?=
 =?utf-8?B?QUFuSFh6aVFwaWdLSWduZGdYOExDb0pyeHRBbHNSMVVXVDJJQkhIaElkMzVV?=
 =?utf-8?B?QUJ2Ynlkc1JReDRLVHhubzZHY2c1ZmlrSDI1STRLc2pnRnRMT3E3K3Z2SDcx?=
 =?utf-8?B?ZXVxSDdGUXErRUNFRUFVdW1DSVAzOVdoeGl6WVRwODRUV0pyejZiUmtEdGEx?=
 =?utf-8?B?RWQyd2xZSEV5SXYreHVjWXFqeG1RU20vUzJYK1gwaU1yc3FNdUsybk1XcmxS?=
 =?utf-8?B?c3QzbFNEZHBIRlgxUFdCdUhsMmFiNEVkbmhPYjN3S1pFZDdBU3JISSt6RHQ0?=
 =?utf-8?B?NE9WcXNabnN2ZkNNb3d6OXB6MFlxMExGd3kxQ2dqME96eDE0WGczbnQ5d3hS?=
 =?utf-8?B?RFA4SlYrMXd3RFozNmlweXo1ckU4U001bFNYUk5ZbDBxN1hhaVpScmNYR0xJ?=
 =?utf-8?B?RHlnaFhNWHYwRWROKzU3SHhmcVVqeVJpcElWZ2xmbmRxTFNqVEtPRzFXUGdm?=
 =?utf-8?B?eW1ZVTJGQWJTaUpRNHV5aXh5QXFWMXQ0REJJcjh2WlVaczlJQkxTaDkzRFp6?=
 =?utf-8?B?NGI5eVlGeWJNcndwWFdJMGZzaytzR3lBQWtaWWN2VjJsb09BdFBlV2hLUWxq?=
 =?utf-8?B?Y1pzTGs2VWpHb1VxMm5ReHZiMVl1YmJOeC8raU4zem8vWWZSdllyL2YvcHVk?=
 =?utf-8?B?ajdVdnkxSll5WkVaZXRWejNCQk9hSlNBY2pTQmFHVWJ1Sm5IZ0l4bW9heVBp?=
 =?utf-8?B?RVl1T3Y2ZjRpNERubUp4aUFQeDBMUEdvWmNtL2ErT21XNDM2NnBydWx5UVRy?=
 =?utf-8?B?bisrWFJWVTd5OUNvSjZ6eWwzenA2RzN5cUNNOTlsaFpqMVVhR3lQNGJ4cHcy?=
 =?utf-8?B?SVp2ejdQWmJPYm5YR0Z0Z1Vmc3RkV082TC9ZYkdpTWc0TFVWZzU3a3o2Zkxk?=
 =?utf-8?B?Q2ZmRkRybHo4SitvY3FSVTVpMEkyUUZQVVN4SU05VG5xOWlvNXI0ZFR4NGhC?=
 =?utf-8?Q?vtW9GITwBNiDw5fc=3D?=
X-Exchange-RoutingPolicyChecked: IgFRk4ELPj2R1GvRbkPKyfoG/h0fUxAu0vQjaiy4b/2EHTVmJcNqlB7mRhpMzVG+BYZQ2CfcblIqTZH86jqIXhzzlTGY/Hx/zXMFXo+uB3gAxEj3Pi5TQjffmCpqqch9HkiW16uK7lSkOSAPKyCq7wjrb/ZVGbs6gLe2RaGqYIU8OrMpbz9ihkplqxXvw+zdPlc1WWVHI+1ED00gCr0J23KMIFan6nvX5RQ+ng1IUlm14iqmWSwR3Pv2fmMISI+nTPJ1u0rLEpLGOAaj7N9M2Odj4VOG3XqTZyYHc9zFCwN9KeXJVxHRygotoTXuSfERVpr9goCssezgAC8aggS2kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 677857b8-078e-4205-e4b4-08df64ed7a1f
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:18:43.0910 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g19mvib0fOO33vHWLrdg/PDeZNWTG5XMiexXiZRfdN1JtyxzvFW7+m0mkKnQ3CSLG91sTqvs0BAg4m1YKOrM/72H7Si6jeR9ygt04jkRaeo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8150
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:27 +0100]:
> The Xe PF driver can import VGPU profile definitions from a binary
> blob encoded as nested GuC-style KLVs. To test that interface we need
> a way to produce such blobs, both valid ones and intentionally
> malformed ones.
> 
> Add a builder that can encode the blob version and the profile
> definitions described by struct xe_vgpu_profile_def. To support
> negative testing, the encoder can omit or duplicate selected KLVs,
> set reserved bits in device IDs or add an unknown KLV, while the raw
> KLV and dword helpers allow tests to craft other malformed layouts.
> 
> The KLV keys mirror the driver ABI described in the kernel
> xe_sriov_pf_profiles.c and abi/xe_driver_klvs_abi.h.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  lib/meson.build             |   1 +
>  lib/xe/xe_sriov_vgpu_blob.c | 227 ++++++++++++++++++++++++++++++++++++
>  lib/xe/xe_sriov_vgpu_blob.h | 151 ++++++++++++++++++++++++
>  3 files changed, 379 insertions(+)
>  create mode 100644 lib/xe/xe_sriov_vgpu_blob.c
>  create mode 100644 lib/xe/xe_sriov_vgpu_blob.h
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index c34917bf2..f041908d8 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -140,6 +140,7 @@ lib_sources = [
>  	'xe/xe_sriov_admin.c',
>  	'xe/xe_sriov_debugfs.c',
>  	'xe/xe_sriov_provisioning.c',
> +	'xe/xe_sriov_vgpu_blob.c',
>  	'xe/xe_util.c',
>  	'xe/xe_wa.c',
>  
> diff --git a/lib/xe/xe_sriov_vgpu_blob.c b/lib/xe/xe_sriov_vgpu_blob.c
> new file mode 100644
> index 000000000..e122c96df
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_blob.c
> @@ -0,0 +1,227 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <stdlib.h>
> +#include <string.h>
> +
> +#include "igt_aux.h"
> +#include "igt_core.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +
> +/**
> + * SECTION:xe_sriov_vgpu_blob
> + * @short_description: VGPU profiles blob builder
> + * @title: Xe SR-IOV VGPU profiles blob
> + * @include: xe/xe_sriov_vgpu_blob.h
> + *
> + * Helpers to encode VGPU profile definitions into the binary blob that can be
> + * imported by the Xe PF driver, including helpers to produce intentionally
> + * malformed blobs for negative testing.
> + */
> +
> +#define KLV_KEY_SHIFT	16
> +
> +static uint32_t klv_header(uint16_t key, uint16_t len)
> +{
> +	return ((uint32_t)key << KLV_KEY_SHIFT) | len;
> +}
> +
> +/**
> + * xe_vgpu_blob_init - Initialize an empty blob
> + * @blob: the blob
> + */
> +void xe_vgpu_blob_init(struct xe_vgpu_blob *blob)
> +{
> +	memset(blob, 0, sizeof(*blob));
> +}
> +
> +/**
> + * xe_vgpu_blob_fini - Release the blob memory
> + * @blob: the blob
> + */
> +void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob)
> +{
> +	free(blob->dw);
> +	memset(blob, 0, sizeof(*blob));
> +}
> +
> +/**
> + * xe_vgpu_blob_size - Get the blob size in bytes
> + * @blob: the blob
> + *
> + * Return: number of bytes of the blob.
> + */
> +size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob)
> +{
> +	return blob->len * sizeof(uint32_t);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_dwords - Append raw dwords to the blob
> + * @blob: the blob
> + * @dw: dwords to append
> + * @len: number of dwords
> + */
> +void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len)
> +{
> +	if (blob->len + len > blob->cap) {
> +		size_t cap = blob->cap ? blob->cap : 64;
> +
> +		while (cap < blob->len + len)
> +			cap *= 2;
> +		blob->dw = realloc(blob->dw, cap * sizeof(*blob->dw));
> +		igt_assert(blob->dw);
> +		blob->cap = cap;
> +	}
> +
> +	memcpy(blob->dw + blob->len, dw, len * sizeof(*dw));
> +	blob->len += len;
> +}

nit: this is a public helper, and with len == 0 on a fresh blob we end up
with memcpy(NULL, ..., 0), which is formally UB. xe_vgpu_blob_add_klv()
already guards it, but an early "if (!len) return;" here would make the
helper safe on its own.



> +
> +/**
> + * xe_vgpu_blob_add_klv - Append a KLV to the blob
> + * @blob: the blob
> + * @key: KLV key
> + * @value: KLV value dwords
> + * @len: number of dwords in @value
> + */
> +void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
> +			  const uint32_t *value, uint16_t len)
> +{
> +	uint32_t hdr = klv_header(key, len);
> +
> +	xe_vgpu_blob_add_dwords(blob, &hdr, 1);
> +	if (len)
> +		xe_vgpu_blob_add_dwords(blob, value, len);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_version - Append the blob version KLV
> + * @blob: the blob
> + * @major: major version
> + * @minor: minor version
> + */
> +void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor)
> +{
> +	uint32_t v = ((uint32_t)major << 16) | minor;
> +
> +	xe_vgpu_blob_add_klv(blob, XE_VGPU_KLV_BLOB_VERSION, &v, 1);
> +}
> +
> +static void add_u32(struct xe_vgpu_blob *blob, uint16_t key, uint32_t val)
> +{
> +	xe_vgpu_blob_add_klv(blob, key, &val, 1);
> +}
> +
> +static void add_u64(struct xe_vgpu_blob *blob, uint16_t key, uint64_t val)
> +{
> +	uint32_t v[2] = { (uint32_t)val, (uint32_t)(val >> 32) };
> +
> +	xe_vgpu_blob_add_klv(blob, key, v, 2);
> +}
> +
> +static void add_string(struct xe_vgpu_blob *blob, uint16_t key, const char *str)
> +{
> +	size_t len = strlen(str) + 1;
> +	size_t dwords = DIV_ROUND_UP(len, sizeof(uint32_t));
> +	uint32_t *buf = calloc(dwords, sizeof(*buf));
> +
> +	igt_assert(buf);
> +	memcpy(buf, str, len);
> +	igt_assert(dwords <= UINT16_MAX);
> +	xe_vgpu_blob_add_klv(blob, key, buf, dwords);
> +	free(buf);
> +}
> +
> +static void add_group(struct xe_vgpu_blob *blob, uint16_t key, const struct xe_vgpu_blob *inner)
> +{
> +	igt_assert(inner->len <= UINT16_MAX);
> +	xe_vgpu_blob_add_klv(blob, key, inner->dw, inner->len);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_profile_flawed - Append an intentionally defective VGPU profile
> + * @blob: the blob
> + * @def: the profile definition
> + * @flaws: bitmask of &enum xe_vgpu_profile_flaw to inject
> + *
> + * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV, with the defects
> + * described by @flaws injected during encoding. Intended for negative testing.
> + */
> +void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
> +				     const struct xe_vgpu_profile_def *def,
> +				     unsigned int flaws)
> +{
> +	const unsigned int f = flaws;
> +	struct xe_vgpu_blob profile, pf, vf;
> +	unsigned int n;
> +
> +	xe_vgpu_blob_init(&profile);
> +	xe_vgpu_blob_init(&pf);
> +	xe_vgpu_blob_init(&vf);
> +
> +	/* PF config */
> +	add_u32(&pf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->pf.eq);
> +	add_u32(&pf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->pf.pt);
> +	add_u32(&pf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->pf.priority);
> +
> +	/* VF config */
> +	if (!(f & XE_VGPU_FLAW_OMIT_VF_EQ))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
> +	add_u32(&vf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->vf.pt);
> +	add_u32(&vf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->vf.priority);


The PF/VF scheduling priority and the VF number of doorbells are optional
in the blob format (see "DOC: VGPU Profile Blob Format" in the driver),
but the builder always emits them, so we can't produce a valid profile
without them. Also we can only omit VF_EQ, VF_VRAM and VF_CTXS, while the
driver also requires PF_EQ, PF_PT, VF_PT and VF_GGTT.

Could we have a way to skip any of those KLVs? Since skipping the optional
ones gives a valid profile, maybe something like a generic "omit" mask
(XE_VGPU_OMIT_PF_PRIO, XE_VGPU_OMIT_VF_PRIO, XE_VGPU_OMIT_VF_DBS,
XE_VGPU_OMIT_PF_EQ, ...) would fit better than more "flaws". 

Thanks,
Piotr


> +	add_u64(&vf, XE_VGPU_KLV_VF_CFG_GGTT_SIZE, def->vf.ggtt_size);
> +	if (!(f & XE_VGPU_FLAW_OMIT_VF_VRAM))
> +		add_u64(&vf, XE_VGPU_KLV_VF_CFG_LMEM_SIZE, def->vf.vram_size);
> +	if (!(f & XE_VGPU_FLAW_OMIT_VF_CTXS))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS, def->vf.num_ctxs);
> +	add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS, def->vf.num_dbs);
> +	if (f & XE_VGPU_FLAW_DUP_VF_EQ)
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
> +
> +	/* profile */
> +	if (!(f & XE_VGPU_FLAW_OMIT_NAME))
> +		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name);
> +	if (f & XE_VGPU_FLAW_DUP_NAME)
> +		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name);
> +	if (!(f & XE_VGPU_FLAW_OMIT_DEVIDS)) {
> +		uint32_t ids[XE_VGPU_KLV_DEVIDS_MAX] = {};
> +
> +		igt_assert(def->num_devids && def->num_devids <= XE_VGPU_KLV_DEVIDS_MAX);
> +		for (n = 0; n < def->num_devids; n++)
> +			ids[n] = def->devids[n];
> +		if (f & XE_VGPU_FLAW_DEVID_MBZ)
> +			ids[0] |= 1u << 16;
> +		xe_vgpu_blob_add_klv(&profile, XE_VGPU_KLV_DEVIDS, ids, def->num_devids);
> +	}
> +	if (!(f & XE_VGPU_FLAW_OMIT_NUM_VFS))
> +		add_u32(&profile, XE_VGPU_KLV_NUM_VFS, def->num_vfs);
> +	if (def->desc)
> +		add_string(&profile, XE_VGPU_KLV_DESCRIPTION, def->desc);
> +	if (!(f & XE_VGPU_FLAW_OMIT_PF_CONFIG))
> +		add_group(&profile, XE_VGPU_KLV_PF_CONFIG, &pf);
> +	if (!(f & XE_VGPU_FLAW_OMIT_VF_CONFIG))
> +		add_group(&profile, XE_VGPU_KLV_VF_CONFIG, &vf);
> +	if (f & XE_VGPU_FLAW_UNKNOWN_KLV)
> +		add_u32(&profile, 0xf0ff, 1);
> +
> +	add_group(blob, XE_VGPU_KLV_PROFILE, &profile);
> +
> +	xe_vgpu_blob_fini(&vf);
> +	xe_vgpu_blob_fini(&pf);
> +	xe_vgpu_blob_fini(&profile);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_profile - Append an encoded VGPU profile to the blob
> + * @blob: the blob
> + * @def: the profile definition
> + *
> + * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV.
> + */
> +void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def)
> +{
> +	xe_vgpu_blob_add_profile_flawed(blob, def, 0);
> +}
> diff --git a/lib/xe/xe_sriov_vgpu_blob.h b/lib/xe/xe_sriov_vgpu_blob.h
> new file mode 100644
> index 000000000..016949276
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_blob.h
> @@ -0,0 +1,151 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __XE_SRIOV_VGPU_BLOB_H__
> +#define __XE_SRIOV_VGPU_BLOB_H__
> +
> +#include <stdbool.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +
> +/*
> + * VGPU profiles blob format, as accepted by the Xe PF driver.
> + *
> + * The blob is a stream of little-endian 32-bit KLVs (key, length, value),
> + * where the 16 MSB of the first dword is the key and the 16 LSB is the number
> + * of value dwords that follow. The profile definitions are nested KLVs:
> + *
> + *   XE_VGPU_KLV_BLOB_VERSION
> + *   XE_VGPU_KLV_PROFILE
> + *     XE_VGPU_KLV_NAME_ID, _DEVIDS, _NUM_VFS, _DESCRIPTION
> + *     XE_VGPU_KLV_PF_CONFIG
> + *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY}
> + *     XE_VGPU_KLV_VF_CONFIG
> + *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY,
> + *                       GGTT_SIZE,LMEM_SIZE,NUM_CONTEXTS,NUM_DOORBELLS}
> + *
> + * See "VGPU Profile Blob Format" in drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> + * and "Xe Driver KLVs" in drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h.
> + */
> +#define XE_VGPU_KLV_PROFILE		0xf0c0u
> +#define XE_VGPU_KLV_NAME_ID		0xf0c1u
> +#define XE_VGPU_KLV_NUM_VFS		0xf0c2u
> +#define XE_VGPU_KLV_DESCRIPTION		0xf0c3u
> +#define XE_VGPU_KLV_PF_CONFIG		0xf0c4u
> +#define XE_VGPU_KLV_VF_CONFIG		0xf0c5u
> +#define XE_VGPU_KLV_BLOB_VERSION	0xf0c6u
> +#define XE_VGPU_KLV_DEVIDS		0xf0c7u
> +
> +#define XE_VGPU_KLV_NAME_MAX_CHARS	15
> +#define XE_VGPU_KLV_DESC_MAX_CHARS	255
> +#define XE_VGPU_KLV_DEVIDS_MAX		64
> +
> +#define XE_VGPU_BLOB_VERSION_MAJOR	1
> +#define XE_VGPU_BLOB_VERSION_MINOR	0
> +
> +#define XE_VGPU_BLOB_MAX_SIZE		(64 * 1024)
> +#define XE_VGPU_PROFILES_MAX		64
> +
> +#define XE_VGPU_KLV_VF_CFG_GGTT_SIZE		0x0002u
> +#define XE_VGPU_KLV_VF_CFG_LMEM_SIZE		0x0003u
> +#define XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS		0x0004u
> +#define XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS	0x0006u
> +#define XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM		0x8a01u
> +#define XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT	0x8a02u
> +#define XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY	0x8a0cu
> +
> +/**
> + * struct xe_vgpu_blob - growable VGPU profiles blob under construction
> + * @dw: blob content as an array of dwords
> + * @len: number of dwords in use
> + * @cap: number of dwords allocated
> + */
> +struct xe_vgpu_blob {
> +	uint32_t *dw;
> +	size_t len;
> +	size_t cap;
> +};
> +
> +/**
> + * enum xe_vgpu_profile_flaw - intentional defects of a generated profile
> + * @XE_VGPU_FLAW_OMIT_NAME: don't emit the name KLV
> + * @XE_VGPU_FLAW_OMIT_DEVIDS: don't emit the device IDs KLV
> + * @XE_VGPU_FLAW_OMIT_NUM_VFS: don't emit the number of VFs KLV
> + * @XE_VGPU_FLAW_OMIT_PF_CONFIG: don't emit the PF configuration group
> + * @XE_VGPU_FLAW_OMIT_VF_CONFIG: don't emit the VF configuration group
> + * @XE_VGPU_FLAW_OMIT_VF_EQ: don't emit the VF execution quantum
> + * @XE_VGPU_FLAW_OMIT_VF_VRAM: don't emit the VF VRAM size
> + * @XE_VGPU_FLAW_OMIT_VF_CTXS: don't emit the VF number of contexts
> + * @XE_VGPU_FLAW_DUP_NAME: emit the name KLV twice
> + * @XE_VGPU_FLAW_DUP_VF_EQ: emit the VF execution quantum twice
> + * @XE_VGPU_FLAW_UNKNOWN_KLV: add an unknown KLV at the end of the profile,
> + *                            which the driver is expected to ignore
> + * @XE_VGPU_FLAW_DEVID_MBZ: set reserved bits in the first device ID dword
> + */
> +enum xe_vgpu_profile_flaw {
> +	XE_VGPU_FLAW_OMIT_NAME		= 1 << 0,
> +	XE_VGPU_FLAW_OMIT_DEVIDS	= 1 << 1,
> +	XE_VGPU_FLAW_OMIT_NUM_VFS	= 1 << 2,
> +	XE_VGPU_FLAW_OMIT_PF_CONFIG	= 1 << 3,
> +	XE_VGPU_FLAW_OMIT_VF_CONFIG	= 1 << 4,
> +	XE_VGPU_FLAW_OMIT_VF_EQ		= 1 << 5,
> +	XE_VGPU_FLAW_OMIT_VF_VRAM	= 1 << 6,
> +	XE_VGPU_FLAW_OMIT_VF_CTXS	= 1 << 7,
> +	XE_VGPU_FLAW_DUP_NAME		= 1 << 8,
> +	XE_VGPU_FLAW_DUP_VF_EQ		= 1 << 9,
> +	XE_VGPU_FLAW_UNKNOWN_KLV	= 1 << 10,
> +	XE_VGPU_FLAW_DEVID_MBZ		= 1 << 11,
> +};
> +
> +/**
> + * struct xe_vgpu_profile_def - VGPU profile definition used to encode a blob
> + * @name: profile name
> + * @desc: optional profile description, NULL to omit
> + * @devids: PCI device IDs of the PF the profile is applicable to
> + * @num_devids: number of entries in @devids
> + * @num_vfs: number of VFs
> + * @pf: PF configuration (execution quantum, preemption timeout, priority)
> + * @vf: VF configuration
> + *
> + * The execution quantum and the preemption timeout are in the units used by
> + * GuC KLVs (ms and us), zero means infinity. The @vf.ggtt_size is per tile,
> + * the @vf.vram_size is total, split evenly between tiles by the driver.
> + */
> +struct xe_vgpu_profile_def {
> +	const char *name;
> +	const char *desc;
> +	const uint16_t *devids;
> +	unsigned int num_devids;
> +	uint32_t num_vfs;
> +	struct {
> +		uint32_t eq;
> +		uint32_t pt;
> +		uint32_t priority;
> +	} pf;
> +	struct {
> +		uint32_t eq;
> +		uint32_t pt;
> +		uint32_t priority;
> +		uint64_t ggtt_size;
> +		uint64_t vram_size;
> +		uint32_t num_ctxs;
> +		uint32_t num_dbs;
> +	} vf;
> +};
> +
> +void xe_vgpu_blob_init(struct xe_vgpu_blob *blob);
> +void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob);
> +size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob);
> +
> +void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len);
> +void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
> +			  const uint32_t *value, uint16_t len);
> +void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor);
> +void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def);
> +void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
> +				     const struct xe_vgpu_profile_def *def,
> +				     unsigned int flaws);
> +
> +#endif /* __XE_SRIOV_VGPU_BLOB_H__ */
> -- 
> 2.53.0
> 

-- 
