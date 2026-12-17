Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8012606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0RMgxBY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E4D510EFDD;
	Thu, 17 Dec 2026 12:17:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 654F2112F97
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 12:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509750; x=1829045750;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=GGFlXua9xgC9gMxDms77z9Vx690rfvyDh+eA2JLWK/w=;
 b=d0RMgxBYAmpiV3K9dMOKJpffiw1C0vUHctswBSjXiHMDkUWXF4Qa8IP5
 uTxfrxkE55v+2aBFupdWvtxEFOsORJT13vrb0bB4TI5TWlLfFcrWdRy4+
 a9RykaPN6wZ9l8hPMKy+8iqWU1VSXk+XZl09VCq37nhsvZLR+fzRxYpcZ
 CRXf4lMRtC3hkjQg+bYwAYGbXktV0k09BdMyIfiudmriruoAKuEQrOXU8
 cs7C0W40nXfDtL1GsFVIba2+hR+Nc+dKlYN9vy25yauauZF6WaHsBBdcv
 L7ZrVjo67n82hgNskZehX/tAkm5H6Y2NjGmyHYkHFyaifekkHg9McW/k1 A==;
X-CSE-ConnectionGUID: YJLNTRk7SWeoTtUehJZoKA==
X-CSE-MsgGUID: U1m3OjqeQCmkU/kK7R6xmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6657044"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6657044"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:15:48 -0800
X-CSE-ConnectionGUID: lEFq35pPSAyJLr5L5ISRmg==
X-CSE-MsgGUID: 71upueV9Tn2IuWXfcOaAlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17846361"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:15:47 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:15:46 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:15:46 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.6) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:15:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BzMX4zBI9b4U7l/SRNcqRzugPvDV8pxf8EgbGOmOfRFIT3ME2skoer9zYxe/LTlsbtPzqtxPlCE19PHwVapy/odRnoKKjrrEUD4J1Jn/OYDtIs8Q/h+0Sn/T41cNdsX9iCS8zbY4bz88cIVQLNptFW3QTfrpKdU5lRj9ER8+pkNRJx5oCXeDg61p7QKa7+aPtmgRfSPVz68LZMLwRWFCyHhmgtbLUDY3WHr8GiFfacqNSZV502gsm2Sxh2ncXFEkVWmyHxuyDujf1Er5Zibd+qb2cja7Tr2iskCeHhEQkxVwlluH8ZwbwRLtRbT91USQKmJk0gnnoacEYgq5S0RQlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GGFlXua9xgC9gMxDms77z9Vx690rfvyDh+eA2JLWK/w=;
 b=uG7NdIvt2YvBPA1lfyPCUAvPkW1A+/I1F2RAJi9KyszY+IWxDlFAKSi9HBryvzyBl7UjWWkj3mZ8wX7II7ZD9A8FamuSq/8NeGwyCTvIHNNO/NHjj28H2WJ4AJ7cGf06rD4WhoLTGPpyYvHGHKO26YrEPSqMHsbooLywXbkY2p2aA2rQwgaGz+Q5E+4Ko/YaIDH4yTfhmW3UlcEgKuOcQBhVjcgW6MIhJeiYObUV2C050D9e+kaWFaAYwFUyyb6ataQAjGCucJHd6polCRdgevP8Z5yVaYQT+xX5ws4lTJU7C2aZ1IcK7SSaeEwsO80BWhJoDeV4ASmYwKG4URS+yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by AT6PR11MB044526.namprd11.prod.outlook.com (2603:10b6:170:110::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:15:44 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:15:44 +0000
Date: Thu, 17 Dec 2026 13:15:38 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 4/4] tests: Use ARRAY_SIZE() for sizeof(a) /
 sizeof(type) element counts
Message-ID: <ayPR4phdFb_ntdlv@kniemiec-mobl1>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <540141fbe2ed8440084e4b8f32c3cf653660dc21.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <540141fbe2ed8440084e4b8f32c3cf653660dc21.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0266.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::29) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|AT6PR11MB044526:EE_
X-MS-Office365-Filtering-Correlation-Id: 64c5c02e-cba2-450b-e9a2-08df5c377999
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|261102123227099003|261021121427099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261009223027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 4t1lUbQxgsV+E9LEPSMaqt6phQWJ4NW09voxoozw4/vCxYWltAK6322vC/yRsX7JWYzCHTvx8QbbEAOPZa4OaJTR62xRoGaAfNLwig6/7zCkL102SU+FDpKhLYInek3h0y4A/Q46zNpo6GEOW34kATBk+Uy+whN76x9G+9MzPehaTs//F2BhFUJDzME55pYCfnaxzF/mN5j4b17YqIT6D8pklNfwwPIC1lHXRQWiZxuTMd8lMee35knw8l9uCMNN3Hub3+Vn2/pB6Ayv5m8osZRDYOvaWLtqct7HxuEsC8r84IsbrDV0PV76EzdFWOZI6tzI3Vuw6AMIaT3dbUHM7vvSX27/gncQWYrq28Hgw9SLA/qtyTmmhvSz8kCKlrILZGEkmMsupMYghwzDepmrUUMxN4H0hkVpksMmiy8UKeg5So6lJm2dvLYS5GM5K9bk79nPsF1e0uY98WgFH1OMkPeByOdJ0hzweyhnjDc18scwfa4Sci94fWjY3O0tSHLqw49T5phSJnHsEVPbbW8eaRVrub2FZGAUT1BFIolsx8zbvRRxhcbkej+egG69fvCnwYWYW8CfCG4MpsBuFSmRsif75xneqVelbBn4rnJWtpgPneB5ytsEF2UwAmQ/0Ou3SMWYRpPlZQTUcRa8nJ1BV78/iBFUR9awslumJvEZr6s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkY0UDV2SFdpZ00rWkRIelF0RzYwaGt4ekN0aXpLRWx5NHJMcTZlTlF6ajl1?=
 =?utf-8?B?eURqVmhYa3lQcmNDb09nelBwbEptalRPZ3FCVEdjUGR6NWFEYisrY2FEcTk4?=
 =?utf-8?B?NHBJUU13ZXpiRS9XZGh3LzJtK2ZZL0F6L21qRmp4VUMrbkZVcyt1MHNsUUZa?=
 =?utf-8?B?Z1FVRFV1WkZzOXIvV3N5ZEpiRVV4RFZzbGozYXh1YTVCUkxtckt4MGtaZEU1?=
 =?utf-8?B?TzNtME9MZjlWVTFyM3RIOWJ5VmhMdEtxS0E3N1NGMU9XTjlYYnF6K2J1RXFa?=
 =?utf-8?B?Z0dRTHdSNVZpeWpnZGk2RDNzdklFbmNzSGZ2amlFMGFVOCtuVUk0MUE2R2U5?=
 =?utf-8?B?OS8yeFBLY09KTnZRckhSYzhHRHo3K0NyRjVGRkFsaE55REJwWG1PS0RBbHZL?=
 =?utf-8?B?UmZqUEN6eS8vQ3F4TFFmVkpzWityejhwMFZ5cHArT1B5ekZjQ2JxUVpoQmNz?=
 =?utf-8?B?RTV2eHN4Yk5qR1NJMjZ2TWEvdmpvdTlJcVh2Ni9xWEd6RklrR0ozTG9jRGJw?=
 =?utf-8?B?andEVFd6dExuZzNpdkNhckRCQVltSy9CL1ExRnhxL0pBWUJmSWpjRTBYaEx4?=
 =?utf-8?B?a1Z1NHBHeXRwYzFtdVR2VWd2Z0ZhTnNKV3ZPTnlXaVNQdFhwcjR1cHVTMnFE?=
 =?utf-8?B?NGZKTlJwaVY2dzFvdExrWTZ4SWZxWUEzYjZyeDF5eGpqR2VNUjhmbnZjUHVH?=
 =?utf-8?B?amV3S2JHUDg2dnNMKzl0WUdzSnIvL1FnSE14WW0zUGt6akpqcVVJNDRmc2Uz?=
 =?utf-8?B?M3hmbzRzenlTZzJqVk5oYzdhbUUrUnZURTJEc1daeDR3MStUbVRRaklNR2tI?=
 =?utf-8?B?dGd0aVk3WnVTejk1Yk44NWVpZk9FUm5XL1B2ZC9nRHE5VlVnWUpBZ2lHNzR3?=
 =?utf-8?B?aEdiV1RsVUtKcGM4TW40YVhjSHVJYVQ0RUVIQzFXTWhPRHVOYWlWM3RSRXA2?=
 =?utf-8?B?cGNObitmVVZVVCs4eDJRV2JFTUtFdENEU0l4VTJ1YXlyelpXVTJFUVA0K0Nm?=
 =?utf-8?B?dU1RMUFMbXlaM05XeE93SS95aTFxdkREaUdhajNhQUdTU1BhQmhRN3ZuYXZE?=
 =?utf-8?B?NTZUbktTdVFKUERGdk1JeU1wMjdONmNoUGRiZ2cxZWtvYmY5SVo4TW53RzY1?=
 =?utf-8?B?N3ZPNDdETzNTbXZVcWRQa0dMRzBtRm5oYW4zQ1FQblZBZGQxZWtmQS9xRTBO?=
 =?utf-8?B?aThrcmt1cU5IRkZkRVBOcGY5UnB1RGJxNTNjdFphUjRsT0haZWxiWXpPMDlR?=
 =?utf-8?B?TzZvQXNKeEx0bGRmVzNJZUlocnlQaXZOeUU5OGZwWlc2WTNtSExtMGZ5YXpR?=
 =?utf-8?B?K1hncmFzVkpPYVRwdlgwQzRrNm5LNmd6bXc4dWxWbkl6NlUvNXBibkFpdUlu?=
 =?utf-8?B?YmorWXg0U3ROWUU1WTZoRE1USlNON2JKYUc5RW95UUJzS1R2Mk83am5JV1cy?=
 =?utf-8?B?U29MOGlhZzB1MVRDMk9yUXBKOVlTUlhLWkVUWnFlNWlsOU0vU0o0VGJzbVkx?=
 =?utf-8?B?VTU0QlNzRlNLKzVQZWg2ZHM3MTdkZXlYaTZzZUlTNmFjbDUzS0N4YnJGTnRx?=
 =?utf-8?B?RlY3ZjJGbGZyWUE2d1Q3UkxYT0JncDkyMjdVWlROc3RkT2owaFNDRlZWbjdP?=
 =?utf-8?B?KzFIc2lycjRIT0VqMnJnS2JFWWtFMnNvNWxKWEZRamExOVZpblh0ckJHZUVm?=
 =?utf-8?B?SWtoLyt2TlZZSUNUeExWQlE2NW8wbm9wSklXVTJURkF1dmZwS2RZYVBKUXNk?=
 =?utf-8?B?RVc0MFBRZGtCNUQ3OWdYRzNpai93a29hMGFwREhlZEU3UWdCRDFIR1o3SzlJ?=
 =?utf-8?B?V1owVXdGcEcxdlQweG0vd1lXMmtDcFVZbWh6Vlg4T0l0Y2JObHlSZ3BVa2s1?=
 =?utf-8?B?c2duajExV3hBZEptWFlSVkd0WG1WektSWSs1Y2Z5VE05ZDFRLzhsaHRCRUFx?=
 =?utf-8?B?MGpibFJkekU4QW02c05TTTFEd1l5VVJPR3hFZ0ZFWCs3bnFaUnYvWlhFZ0xU?=
 =?utf-8?B?QzRTaUxrbzhteWg5Y1BkWW1vRklnUzB1OXhyaXNmWkp2RG9MeFhrZjFCRU1K?=
 =?utf-8?B?ckJXSWpQL25GVmNlWk5vcFAxNk5FVmRzc21PNlBNckNvWS8xTkdDVXJTN0R4?=
 =?utf-8?B?c0ZQMUdISUsxTHczY3owY210OFBhbmt3UnZGMnAvZHZuN3VWTmkxSmsxQko5?=
 =?utf-8?B?TUhnYmJKSlk1RXdOR01WTFNKbmRaS0MwaU4rbjM0VjJXRlFxVm55YnVDMWYr?=
 =?utf-8?B?SzJLNFBCVmtDZldYQkN5dFBMZ25nZVU5ZkxhbDJ3VUIxaDkwTng1SUExMTlI?=
 =?utf-8?B?Z1Jsc3dMdnQxamF4dlBXRDJKcmZRZDB6VGIrckVteTVKckN1bnFBVEhJZnVM?=
 =?utf-8?Q?syyTODYwj3Jaw9/g=3D?=
X-Exchange-RoutingPolicyChecked: Sg09zXudvPBQqjVU1vPXCdGTcKQCFzYjEbd4XU4EmJqV63gxCWjg3vyfOuQv3suiju7QdSce3OcKjwWxyRWathy/ROm9EHw93po6YVCXUp8SZdptvRRMULqm6NMDBQ/nbUV+Lpz56i+wLiI9v/5mHA8j9XyOcGNwrr+Lr2F4ZRcj7T64yDYqvbADEPSIW64dPk9B6YEQV+9PwBmfQ4KZOywMJtodbVZxYfqdQJYFFy6OpfWT3T8UXyRdM7lfeaZz6158bUjN/DEUBydPn620//hb+2qDmXLmKDavpqLYf9V0MZvYIhIZi0f6rbn9VQKRO/1DgfqO47ueOdbQPzsPhg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64c5c02e-cba2-450b-e9a2-08df5c377999
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:15:44.4212 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jWoxubMlT190X6QMK1srK5jgu6Nteaoz+7sLxS09M3E3ucYcnKlRP39gp2X8upwK+UbEONsZdJdNxFE5/Br8n9Z3cQTO6oISZAdXyHGO3B8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR11MB044526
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-15 at 11:12:56 +0100, Sebastian Brzezinka wrote:
> Convert the remaining places that compute an array element count by
> dividing by the spelled-out element type instead of a[0]. The element
> type matches the array in each case, so ARRAY_SIZE() yields the same
> value and survives a future change of the element type.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tests/chamelium/kms_chamelium_audio.c | 5 ++---
>  tests/kms_writeback.c                 | 2 +-
>  2 files changed, 3 insertions(+), 4 deletions(-)
> 

What about tests/amdgpu/amd_vpe.c? You did add the header to it earlier
in the series but there's no other change to it, and it has two
instances of sizeof(array)/sizeof(uint32_t)

Thanks
Krzysztof
