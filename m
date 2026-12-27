Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7C0606A31A
	for <igt-dev@archiver.kernel.org>; Sun, 27 Dec 2026 17:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P4f8AYir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DD4210E59A;
	Sun, 27 Dec 2026 17:22:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3F2610EA82
 for <igt-dev@lists.freedesktop.org>; Sun, 27 Dec 2026 17:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798392052; x=1829928052;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=9peh/jcZPhFs7kO40xnZmJ5t9KEaFBGJKQfeIgruV8k=;
 b=P4f8AYirjU1zbt5tNyoZ0/e66eqcLi7dbBwqV04nQEVIZ3AuIXo05jB+
 y81CA3vmVCUfcPHz9JDBNWZDZ/dTD2C9fEqORz4A8NwClofS/fs48KQSv
 i4go+cFXD+e9nnsGHy3Qnn9E/CVWwAm+1nGx1BbH0cj6K6na5fuYgNtih
 LfNlQYxqO6twVGwW+vTZ1JQ1aNOwzA3bQX7RqNMZgSk9tgPDFDXR9NuzH
 hbbmjVRKO08mNIZP48seuvoO/rD6P1MSo55av8AF2RPCfraT+9V+Yv0I5
 32c5Wb2PA6P5qgX+HZVFuwgI7Ww2Gc+lazDRSeI2+GQ0xSHa6Y8y+LnlQ Q==;
X-CSE-ConnectionGUID: rBWJOKCcQKq9PU+n2kNQEQ==
X-CSE-MsgGUID: gcljUsdYQG6akdxi1R6BjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7216887"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7216887"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 09:20:52 -0800
X-CSE-ConnectionGUID: rKA38f4rSZa9wxNWClTKUA==
X-CSE-MsgGUID: vqoH5exzRyK1HUhji+9HwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; d="scan'208";a="20370649"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 09:20:51 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 09:20:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 27 Dec 2026 09:20:50 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 09:20:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WCVfw/ssSjo5Rv0qEDOxMMqGlj4/ndEXRYEIbyrQu5SuUDKkMwd+6LNkwJfLBQ5Vn+ZIowy/K7Dd4Xk0chzth6G+ZIX8f4yFiNjMLwywhSiHbmGSSh2v0IQfvxqxRFclZX4GQT4uUSXCZo5kpYqxPJh9RKKvwwt+GtI0W9v/axFO9e4qcdx+Anhc0N0XEDCdMPueq2bN4VXZ3DB8CuRC1eer/LXlj9a8vgKz2EFKexyXBIVMuiFciRhYXc11HafdRBp/+5i+MOYIX6oMrAwLGTINM/QvVWEqSbpH6+HpriY+jYGCuUeOdpKZyARHvGO8qQ43ASLQ7YQfoddRJgc8pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9peh/jcZPhFs7kO40xnZmJ5t9KEaFBGJKQfeIgruV8k=;
 b=OFNX9g8jz1Qu2J/lcE8MJNAX524lvdirB7xnCgrya95VufiiZPD2ezXZdEGUitOivlSCxd9122Jpg6GvuOkS21vhOdOPyUp3hfpdkCw1xu5tNRCQGhc8TxDwMBZHFhL5V2Ght/xPectkDdEia9HDajmiwDwKJUDu0Lpil3T+49tJSn20s5gvHll3TfQL8ebzBBwDPRbyFm9aZQW7MkUKUZ+75E6vqhhu+0Ee+4ytqe+O+H8++sUHu+s2afHZMDXYyc/8RoVIsI4cJ8HiJ9GWOnG3NAh9QzvXuJ+HW2zpnDByVBoDI9u37QifEPBFWFZJ1EheWwvWcENMCfnyUgyckw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7651.namprd11.prod.outlook.com (2603:10b6:8:149::8) by
 DS7PR11MB8805.namprd11.prod.outlook.com (2603:10b6:8:254::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Sun, 27 Dec 2026 17:20:42 +0000
Received: from DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f]) by DS0PR11MB7651.namprd11.prod.outlook.com
 ([fe80::901e:b308:292b:1b2f%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 17:20:42 +0000
Message-ID: <97b9a919-d07c-425e-a8b4-c7792a9bba76@intel.com>
Date: Sun, 27 Dec 2026 22:50:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tests/intel/xe_ras: Introduce error threshold
To: Raag Jadav <raag.jadav@intel.com>, <igt-dev@lists.freedesktop.org>
CC: <riana.tauro@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, Gupta Anshuman <anshuman.gupta@intel.com>
References: <20261223113638.2720122-1-raag.jadav@intel.com>
Content-Language: en-US
From: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261223113638.2720122-1-raag.jadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0083.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ad::9) To DS0PR11MB7651.namprd11.prod.outlook.com
 (2603:10b6:8:149::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7651:EE_|DS7PR11MB8805:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a5accf5-ea70-409f-347c-08df643dbbd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261021135927099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|261026135527099003|261026121527099003|261021130227099003|261021123027099003|261021133027099003|261026140227099003|261026130827099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: zjU4PVo8EpemKoXr3E2drBojnqKi9wWKzxnS8S+FW+dN0aVaFtLaYOu0rUP5iHLLBTMP0LQKHhG1UNntt2pUt5iAPVRr4J8dgR92+uziag7MzHvw1wLPUJb9F9kR55Vp2DHE4Lihz6L4WDLeFbx1tyWcLXk5BStqRl9IcUDiKoKFHVgnu08r2tWp0flQcxw73tkluM0txhQ/MBg3t27mLWEKTr1JJ0qvRIE5uCmlF2MLGa3g/FwMcglquIhXkLgU1oNibrm1Y2/kXiNRI8FwinlcPVGd5y62OC2s6sNUdVUS4ZZLxNRAGmhjzjAu2hGdKozGXOzLWp6t+ylCU+tKM/YmaQvP6+ua8NmWZKsnJ8+zwXkCBlbj4xIwwq8rbIEFVt48I4kN7gzjbRKJKfBQu4PNQPU/slPSCfVUbUAc0/66XDoIp9wUKYWNxOTyvUWc5+Rg64szjjxXo7iLVQLd3TLaSrCQEUavzbjH18XKmhuqQ6qyRmukp8JWLD10d1xbDjiDSM4QlBq0Sy9qUiRQuSp+VLaKgxn251U+6oRh36bM8Pbogps7sTB2CrrMRg09TYv7MadKH2sz+lC9q5/lu3+WeHd6uRjD7x9Ki28KsfM4g5AXoo6IBCrgf5ndXCmv8rVTgLV1NHgOK0vuqpL9DlBfm5DQX2+8pkG/L5u+HCI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7651.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021135927099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(261026135527099003)(261026121527099003)(261021130227099003)(261021123027099003)(261021133027099003)(261026140227099003)(261026130827099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ditVeTYzSDA0NkdhU2ZVcXBMMDBOMVVZUURpSWdjWlUzMlUxVzViTXEwUGdm?=
 =?utf-8?B?QWRNSjhvZjVXblBTRVYvbWVVZEpiSGZUdVhwc3J0dmlZT2pYS1pUYTZuOUtF?=
 =?utf-8?B?c2g1bHF2c2M1UXFFQnFMTGphRWIvdVRPckxpRCt2U0lsOEdQSDVQaitZVGU4?=
 =?utf-8?B?OUp2UzV5dE9zanlWRWhibDV1L1pGbzNsNjdjMjhiVCtxNjAyYlBkM3o5V1F0?=
 =?utf-8?B?ZDBpVjU3VGgrVVhhVjF1L2pINGZjNm9PaTBBald3d2VKbnViK2Y4c25aOVB5?=
 =?utf-8?B?cUErendmb1I5NzVzdndOTUMrRE9uMi9LNklTZkNSYzNTeHEyQzMwQ0NCNTFw?=
 =?utf-8?B?cTlvdGZpMTVUYmszUmo4VGNVUjNneFQ4RTEvYkRXUUFTNGdFN0xGQmNRVnI5?=
 =?utf-8?B?Q3ZEQmNpT05OWHV4ZlBMQ0NSZ1RaSGdhT0Z4WTBsTFBnOEdLRnp0bXoxZDdu?=
 =?utf-8?B?MCtLY1liVGhWSC9VN1kyRkUzQjdNQnJqODI5V0NuUCsvTGhIM1RDbUFOVzBU?=
 =?utf-8?B?UkxDRWV4alpJNG9IcFFVeW1jUXRaSnBndmxKeDhaV0xsSnNUQlA5cUptckhn?=
 =?utf-8?B?blE4STI4OHNZT2NOVlZJRDY5OWhoZTl2Um1Zd3Vzdi9BMEg3OTYxa0FDRHZY?=
 =?utf-8?B?VStxMVlEWHIvY042WFJOQ21venNsUXUzcEpkQkY3ZFM5dTJwNFBXYlQyOHpI?=
 =?utf-8?B?cG9pc0ZNcUF6TVN2Z1BKOGRXWnB1ODFiSzQzTDJiNEVGbm5TWWdBZUVxUXZW?=
 =?utf-8?B?bkFmYXN2dFFXSThGMFVXWCt2WUVBK2pTbVd2MUFuRHdXak1tMDhPK0cwdTlx?=
 =?utf-8?B?WWVYQmR1R3BXckdLQThZdit3VnZES01TdVNoMEJGRHpOZGR0SThsYXNnVVdG?=
 =?utf-8?B?Q0VaNVNaVDVLN1E3S3ZLQVFqSy8yL1JwOHVROGFuV3NpV0QrMm11STlyTTlt?=
 =?utf-8?B?bm1ZSWZaTDQ4cHRNNTVpSmZoMGJBbFl1Q2dSS1FRY25VZ3NMYVlabnJRMFgv?=
 =?utf-8?B?TFYvYndsM3lWWGZzWThTK2FCSmdvZWk1OVM5d21MaE1iYmN4QlJZVHVmMnRD?=
 =?utf-8?B?MlRsLzVMdjhqZll3V3hYYWkybUhINXNUa0EzTGJueGFiN2Irbk8xWlpIdy9z?=
 =?utf-8?B?WWhFOUFsL3FXV0JmTWZHb2tpYTVqa1RQTkVKTjFSOWxhbXZRYS9EaEc1ZUJG?=
 =?utf-8?B?T3VIbVNoYmlIcXU0cXQzaFNveVBYU1NuZm9KTlV0UW9FSThFcVFqZGxTTGdL?=
 =?utf-8?B?c2YrVUxnUFlqSHJRNmc2ZXVVYTBxdFBsQzdqWGM3MWpFMUNiR284OVdsZk5L?=
 =?utf-8?B?RWFoeHBEcTBob1A3M0tIc2xiT0R6M1VHU1Y1ZmJ3emhIQ1IrenJ2b2tPeUhi?=
 =?utf-8?B?Q1JoMkFQS05RcXNKbEcwVHI0ZEREQ1F0SEZvdnZMTjl1SjFrWXRuV1lrSXI4?=
 =?utf-8?B?akJSVnFyVmJ5eS9LSDZpdkJnNkNwWm1QM0VRODU4K2VLYmVpUjVEVkk4Qmk0?=
 =?utf-8?B?K1Q1ODhFb0tkcXdPNFUxcG4yNjRhc3d4NnI4Qm9EemRQYXB1UmFQSW4vaFh2?=
 =?utf-8?B?RGUyU0gyU1RGQmVOdjdwRzlVcmFHdDhUQjFNbVlZWlNxRUdZUEdOeWRkUWFF?=
 =?utf-8?B?bU51bmlGcFEvU3lhRVZ4RWR6Vm1kK2poVmN4NzJhRXNqK3pIYk1Cd3c2QkZz?=
 =?utf-8?B?V3ZRbHVjcXpuUmMycjRpVVEydllaa3Fhamhka25mM0VrUkppaXA2ZVpYN2tB?=
 =?utf-8?B?WG5zaUZRRGJHS254Ri96Nm5XdG9sbkpNdkUwelRvV0xhZVllbEcvQVFKYUw5?=
 =?utf-8?B?TjgyZldmb2x1ak55c0JEY1RLZTJvMHVjV3BsYys5Q0xDbTJmaytsdEpSSEhu?=
 =?utf-8?B?d1hXbTlBTGkyY3lod2o0RDhKa21kVXcrK1BPNm9BdzVwQ0tQcDYyd1lGVlBs?=
 =?utf-8?B?QThnODRoQ2pxRTZNQlV1Nm1LWUpJekMwSHlQREt2TVZXWjYzbllLSGNVVEJi?=
 =?utf-8?B?aTVEdWs5OStvRGxPem5nMFNPcU9vdXhIb1MvY0c3VzJwWmV2aXBvU0Ntb3I4?=
 =?utf-8?B?RFZxWDhTS29LWHVFZlp2THFhQWorUjJNNVpPdHdIQVVHZ0pUUUZUcjZTcTd4?=
 =?utf-8?B?bXZIbWxFckYwbUJYODF3UHBmc0c2Z0szZFBjREVYaE5kQjNOLzlpMndsYzJY?=
 =?utf-8?B?cmVWUnEzU3gzbzY3RlgyUDR2bzZSVFFoR2xhVXBrVldKM01XbHZvOFBMWTA5?=
 =?utf-8?B?MXE1Q0pLV1RGYStnTWt4cE14ZGNhS0QxdzBoTWtvbmtLYmhiekY1QnRqZVJM?=
 =?utf-8?B?dDBmK0dPN1hWdGVydWJvVWQwcUs5dFVlb1RrTFpmNzNLV3I5MGhtSkhMR25j?=
 =?utf-8?Q?5wKGr8LAhUJGzTlth15nbC2LaMrpqJVasPBn7?=
X-Exchange-RoutingPolicyChecked: NYBLMwzMn7VIhcNjAAMIWGxQpu3BBiueNS8MYorDiVzzs/WLpfJpl/9kpt6pvDPFQOyByJgc5b3X7ST1WDHvBy++s8a01NfSTr81SvL7fFq8k94mxcp8mpwliG750gKVcejYC7wBP8MV6HD9hmDEL1BixJaOLhiFO25QIBoBjzuZKK7e/73VqkFHp8h9KEaSh2Inc+3UJeMJMXRVcJI51hMmoac9cJEiiwGMMD/OIbnJPd4nbkv4Md26m1fBylLJrsqR8kgW8bnGErXOB4JPVqhwfn+iyMZMoADTYkmnvzfubsRhuTYZ7xcocQiJ0BbFoWpPaAQNPvYnl/LKxMJ5Dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a5accf5-ea70-409f-347c-08df643dbbd4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7651.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 17:20:42.0465 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q4AWRCxpHuSgeKLsIkjIM0/Vso4ljqfLW2C2BOhStPlG15smK9vM93UA5zYbeLIHPTEO1hyX7a6p6hWcYGpBgaVx9jtZL/cTkFA9/PQZRoQX4Misqph21/2hIe9RbADg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8805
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Raag,

On 23-12-2026 17:06, Raag Jadav wrote:
> Test get/set error threshold of the netlink error counter.
>
> Signed-off-by: Raag Jadav <raag.jadav@intel.com>
> ---
> v2: Reuse igt_drm_ras_nl library (Ravi)
>      Replace dynamic error counter parsing with static (Ravi)
> v3: Use HAVE_LIBNL config to build error threshold subtest (Ravi)
>      Sanity check orig_threshold before restoring it (Ravi)
>      Refine failure messages (Ravi)
> ---
>   meson.build          |  12 +++--
>   tests/intel/xe_ras.c | 119 ++++++++++++++++++++++++++++++++++++-------
>   2 files changed, 110 insertions(+), 21 deletions(-)
>
> diff --git a/meson.build b/meson.build
> index 820a732ae..fb7db5642 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -184,6 +184,14 @@ gsl = dependency('gsl', required : build_chamelium)
>   alsa = dependency('alsa', required : build_chamelium)
>   libcurl = dependency('libcurl', required : build_chamelium)
>   
> +libnl = dependency('libnl-3.0', required : false)
> +libnl_genl = dependency('libnl-genl-3.0', required : false)
> +have_libnl = libnl.found() and libnl_genl.found()
> +
> +if have_libnl
> +	config.set('HAVE_LIBNL', 1)
> +endif
> +
>   if xmlrpc.found() and xmlrpc_util.found() and xmlrpc_client.found() and gsl.found() and alsa.found() and libcurl.found()
>   	config.set('HAVE_CHAMELIUM', 1)
>   	chamelium = declare_dependency(dependencies : [
> @@ -408,10 +416,6 @@ endif
>   build_testplan = get_option('testplan')
>   build_sphinx = get_option('sphinx')
>   
> -libnl = dependency('libnl-3.0', required : false)
> -libnl_genl = dependency('libnl-genl-3.0', required : false)
> -have_libnl = libnl.found() and libnl_genl.found()
> -
>   subdir('scripts')
>   
>   subdir('lib')
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c98a10f00..fd1fa6a4d 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -8,8 +8,14 @@
>   #include <unistd.h>
>   
>   #include "igt.h"
> +#ifdef HAVE_LIBNL
> +#include "igt_drm_ras_nl.h"
> +#endif
>   #include "igt_sysfs.h"
>   
> +#include "intel_chipset.h"
> +#include "xe/xe_query.h"
> +
>   /**
>    * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
>    * Category: Core
> @@ -28,6 +34,9 @@
>    *			   operational.
>    *		critical - The gpu is in a critical state and may not be
>    *			   operational.
> + *
> + * SUBTEST: error-threshold
> + * Description: Test get/set error threshold of the netlink error counter.
>    */
>   
>   IGT_TEST_DESCRIPTION("Tests for Xe RAS");
> @@ -46,22 +55,32 @@ static const char * const gpu_health_states[] = {
>   static struct {
>   	int sys_fd;
>   	int orig_health;
> -} gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
> +#ifdef HAVE_LIBNL
> +	int orig_threshold;
> +	struct igt_drm_ras_nl_context nl;
> +#endif
> +} ras_ctx = {
> +	.sys_fd = -1,
> +	.orig_health = -1,
> +#ifdef HAVE_LIBNL
> +	.orig_threshold = -1,
> +#endif
> +};
>   
>   static void restore_gpu_health(int sig)
>   {
> -	if (gpu_health_ctx.sys_fd < 0)
> +	if (ras_ctx.sys_fd < 0)
>   		return;
>   
> -	if (gpu_health_ctx.orig_health >= 0) {
> -		igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
> -			      gpu_health_states[gpu_health_ctx.orig_health]);
> +	if (ras_ctx.orig_health >= 0) {
> +		igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
> +			      gpu_health_states[ras_ctx.orig_health]);
>   		igt_info("Restored initial gpu_health to '%s'\n",
> -			 gpu_health_states[gpu_health_ctx.orig_health]);
> -		gpu_health_ctx.orig_health = -1;
> +			 gpu_health_states[ras_ctx.orig_health]);
> +		ras_ctx.orig_health = -1;
>   	}
> -	close(gpu_health_ctx.sys_fd);
> -	gpu_health_ctx.sys_fd = -1;
> +	close(ras_ctx.sys_fd);
> +	ras_ctx.sys_fd = -1;
>   }
>   
>   static bool valid_gpu_health(const char *s)
> @@ -83,19 +102,19 @@ static void setup_gpu_health(int xe)
>   	char *health;
>   	int i;
>   
> -	gpu_health_ctx.sys_fd = igt_sysfs_open(xe);
> -	igt_assert(gpu_health_ctx.sys_fd >= 0);
> +	ras_ctx.sys_fd = igt_sysfs_open(xe);
> +	igt_assert(ras_ctx.sys_fd >= 0);
>   
> -	igt_skip_on_f(!igt_sysfs_has_attr(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR),
> +	igt_skip_on_f(!igt_sysfs_has_attr(ras_ctx.sys_fd, GPU_HEALTH_ATTR),
>   		      "gpu_health sysfs attribute not exposed by driver\n");
>   
> -	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
> +	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
>   	igt_assert_f(valid_gpu_health(health),
>   		     "Unexpected initial gpu_health value: '%s'\n", health);
>   
>   	for (i = 0; i < GPU_HEALTH_VALID_STATE_COUNT; i++)
>   		if (!strcmp(health, gpu_health_states[i]))
> -			gpu_health_ctx.orig_health = i;
> +			ras_ctx.orig_health = i;
>   
>   	igt_info("Initial gpu_health: %s\n", health);
>   	free(health);
> @@ -107,7 +126,7 @@ static void test_gpu_health_state(const char *state)
>   	int ret;
>   
>   	if (!valid_gpu_health(state)) {
> -		ret = igt_sysfs_write(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
> +		ret = igt_sysfs_write(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
>   				      state, strlen(state));
>   		igt_assert_f(ret == -EINVAL,
>   			     "Writing invalid value to %s returned %d, expected -EINVAL\n",
> @@ -117,11 +136,11 @@ static void test_gpu_health_state(const char *state)
>   
>   	igt_info("Setting gpu_health to '%s'\n", state);
>   
> -	igt_assert_f(igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR, state),
> +	igt_assert_f(igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR, state),
>   		     "Failed to write '%s' to %s\n",
>   		     state, GPU_HEALTH_ATTR);
>   
> -	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
> +	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
>   	igt_assert(health);
>   	igt_assert_f(!strcmp(health, state),
>   		     "gpu_health readback mismatch: wrote '%s', read '%s'\n",
> @@ -131,13 +150,72 @@ static void test_gpu_health_state(const char *state)
>   	free(health);
>   }
>   
> +#ifdef HAVE_LIBNL
> +static void restore_error_threshold(int sig)
> +{
> +	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
> +	int orig_threshold = ras_ctx.orig_threshold;
> +	int ret;
> +
> +	if (!nl->sock || orig_threshold < 0)
> +		return;
> +
> +	nl->error_threshold = orig_threshold;
> +
> +	ret = igt_drm_ras_nl_set_error_threshold(nl);
> +	if (ret)
> +		igt_warn("Failed to set original threshold (ret=%d)\n", ret);
> +
> +	igt_drm_ras_nl_cleanup(nl);
> +}
> +
> +static void test_error_threshold(void)
> +{
> +	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
> +	uint32_t new_threshold;
> +	int ret;
> +
> +	ret = igt_drm_ras_nl_init(nl);
> +	igt_assert_f(!ret, "Failed to initialize netlink socket (ret=%d)\n", ret);
> +
> +	/*
> +	 * TODO: Fetching node_id and error_id dynamically is pending to implement.
> +	 * For now, using node_id=0 (correctable_errors) and error_id=1 (core_compute)
> +	 */
> +#define NODE_ID_CORRECTABLE_ERROR 0
> +
> +	nl->node_id = NODE_ID_CORRECTABLE_ERROR;
> +	nl->error_id = DRM_XE_RAS_ERR_COMP_CORE_COMPUTE;
> +
> +	ret = igt_drm_ras_nl_get_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to get original threshold (ret=%d)\n", ret);
> +
> +	ras_ctx.orig_threshold = nl->error_threshold;
> +	new_threshold = (ras_ctx.orig_threshold % 16) + 1;
> +	nl->error_threshold = new_threshold;
> +
> +	ret = igt_drm_ras_nl_set_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to set new threshold (ret=%d)\n", ret);
> +
> +	ret = igt_drm_ras_nl_get_error_threshold(nl);
> +	igt_assert_f(!ret, "Failed to get new threshold (ret=%d)\n", ret);
> +
> +	igt_assert_f(nl->error_threshold == new_threshold,
> +		     "Error threshold mismatch with set value\n");
exit handler to restore the original value will be executed at the end 
of the process. So, restore the original threshold value at the end of 
this subtest, so that other tests whichever runs post this subtest will 
run with original threshold value.
> +}
> +#endif
> +
>   int igt_main()
>   {
> +	uint16_t dev_id;
>   	int xe;
>   	int state;
>   
>   	igt_fixture() {
>   		xe = drm_open_driver(DRIVER_XE);
> +		dev_id = xe_dev_id(xe);
> +		igt_require_f(IS_CRESCENTISLAND(dev_id),
this check blocks other tests such as gpu-health functionality on 
platforms other than CRI. Can we restrict this check for only threshold 
subtest?
> +			      "This test requires CRI GPU, but found device ID 0x%04x\n", dev_id);
>   	}
>   
>   	igt_subtest_with_dynamic("gpu-health") {
> @@ -153,6 +231,13 @@ int igt_main()
>   		restore_gpu_health(0);
>   	}
>   
> +	igt_subtest_with_dynamic("error-threshold") {
can igt_subtest() be used here? igt_dynamic() is not there inside the 
igt_subtest_with_dynamic().
> +#ifdef HAVE_LIBNL
> +		igt_install_exit_handler(restore_error_threshold);
> +		test_error_threshold();

Shall an else case with a test skip message in case of libnl not found 
helps CI to check the test. otherwise it silently skips and test result 
shows as success and CI would not be able to catch the skip.

Thanks,

Ravi Kishore K.

> +#endif
> +	}
> +
>   	igt_fixture()
>   		drm_close_driver(xe);
>   }
