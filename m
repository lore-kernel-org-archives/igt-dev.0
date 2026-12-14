Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799F9606A329
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 07:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqHSZ54W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 177B910EB49;
	Mon, 14 Dec 2026 07:29:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F9C410E544
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 07:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797233317; x=1828769317;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=hNLODwRG4r8dC/HR/LReIHxaIVUBYT71wMP8I4za0/w=;
 b=YqHSZ54WuHl0sbLgjTgfkoXeyQVtoxqJxedkUKhYIVtjKQes2vq39AH2
 LmhusGdi7PuViO5GcNPt24PxrivRl60tomMNzHqQ63giJt7uv0Pn2GIOg
 T9AIBhMST162ZL7dKjVKrESx0MnjNKl68IDvidfl625VBtChiTff00aHN
 JbUARS0vKnVw1UU0KA0dYNaGcJkVpGb4O6TBBtMFhaWGRx+qwVbZOtIES
 96YUkwA2X0dwmOjcXNsattVig4/tFh2+XYuURDXsQXu4eXqmkANpoC27l
 IXEyE1eRhOalXjKjQX3cxJDCO+5zoyN+ql7T/sQsc/sK6SDzYLgw8l3/Y g==;
X-CSE-ConnectionGUID: XYwdh1suT0eiyTX5SCFqNA==
X-CSE-MsgGUID: W2LS2hueTXWcHNLQxQO18g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6359720"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6359720"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:28:36 -0800
X-CSE-ConnectionGUID: bnhEXuOkTtyZzB3wajCowQ==
X-CSE-MsgGUID: MseQhZDaR8CJ16atjEhK9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16330678"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:28:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 23:28:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 23:28:35 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.19) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 23:28:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hWQjq85AMS4c7Cygr2gyTe1RQtswG8ppUHnFApKy0cYCqGwtqI8aBBgG+JLHSM7fPhYKKhzsvSnBGspnkf/J9to+wzIHOqMZw6tvkV96zWMpl6QdIQRB5ytsPzQRs6MHh0BkCwzVST1sK7VsDHpgJmsK+0PQijR1i4smg50YHy5CLTmvns14SgtwmJ8wRPVcLSPEIEryijXzDGnTLTBgQ9a7EOaAKVhhqCWsJp25HBxHDtmXsaX6eLVN82q7H8COhxgk+q6XcrshQiOYqWS3c405WssgyhQRCeT6Y2V7okkuwkyHmUFqy4SCyDGXO+PAJlIsW5nCamELSm2ncz379w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNLODwRG4r8dC/HR/LReIHxaIVUBYT71wMP8I4za0/w=;
 b=sA9RD689sGBhUz5Ys3lDZcMHTmukNO2ISK7no4rhD1JNuKuBrZtNsqRU4t+BF3YfVvmJ9L+Bsfob0ypSlJl4czuBi+z30TvMGKzXyMtQokvSapMzKtlyjlvstgRWboUQlEYzTAnZSA3I8M/lfNlTZHAT7aU+nIg8ov1DsS7mG5pBth3RZT4LdJObmgEkma5oJVXtL2BAJJXnW9GCxTYCsjMqA4eJOqNZBbKols+wX59mfYE1f29Qt3cIYSSP6933pef7OSVsanOUuSGxm1mangMCv4GlSN+YYu1mlW3Q398HbXK55GLeBRLohAsXkdCzk1sf8iTJ1CP/XCJC2PDKKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by IA4PR11MB9204.namprd11.prod.outlook.com (2603:10b6:208:56d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 07:28:33 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 07:28:33 +0000
Message-ID: <fd6deee8-66bd-444e-a60a-5a747143473c@intel.com>
Date: Mon, 14 Dec 2026 08:28:29 +0100
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOKclyBYZS5DSS5GVUxMOiBmYWlsdXJlIGZvciBsaWIvZ3BncHU6?=
 =?UTF-8?Q?_Core_library_fixes_and_improvements?=
To: <igt-dev@lists.freedesktop.org>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <179713283244.1715.11167386488853181440@6630a4f26a2b>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <179713283244.1715.11167386488853181440@6630a4f26a2b>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA0P291CA0014.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::19) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|IA4PR11MB9204:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c2033db-2b7e-4ec6-130f-08df59b3dba9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|4143699003|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021133027099003|261021123027099003|261026130827099003|261022113327099003|261022105027099003|261022115727099003|261021135927099003|261021130227099003|261021121427099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info: zl16WKMphuqSto1EZMeUZAWo4KhYj9/BYHMx3pu85sXPzeTQKqqswV94Rk9roizPsQrOBG9d9jrVtSzpcNFJhER9DCCMV+k8ZkIm3FSMxHVhGFLox90lsxugX0fK3Qf+Y+glnPtNH8z1HYy48+A1i/Lb2PxbQskhrcLUElkjYa5gW9a4x+CICYv2P1RUYUF2zivjUWDYQUq5PHGaARYXXJ3lzYK3XAZSEeUwxblJ/BRsGFqZqQ82bNIUykAo9+jFiTB8bVKEEt2QlC7pL1zuxMZUKLzzuM2LV1YsiXiZmJmZaY0uASaZmN5QfykPDGyqDudpHX1jYcPPJlPkX6usw+LLKuouw5zrOrWYOS8q5hZpIFk8TAQeYg3CsVi6Kb8XKEGSRB4Ric3UJJst9FlME7R7PSDnLuI1DMQ/mPNpO2pE32ltuI4RME85nP5qsvzbs01L0h9pdflYaY81mXVdaquRbU7wQD6KYVc45P+RPf4BuqJVTxBONsAuNMjwdwsMxzk5EmmV08O/tFSAtB6bMtgtM9EaYIwMituFb3b7NxGBSWjLZZkStTmpGGCe/eCcfbl/gsKXqTnVeYM//zQiJyjWgwkVIy4Am2CwbzWmc7i5VXQQ2zrpmbl+nc/ANPqu
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021133027099003)(261021123027099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022115727099003)(261021135927099003)(261021130227099003)(261021121427099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RllzMHkwRXd2REZkNEZ3dWtzYmM1VWQyN2ZNcGx5dGpESHVybWc0WDhPSk54?=
 =?utf-8?B?TWpxY1VvWWk1NHNxS2tVdk95ZHNvUVN4RVp3cWFhODZ4eTZWNDBOMzFwMTlJ?=
 =?utf-8?B?dXNGb3Jwb1EwZjRIQ3hMUmxDQWhwME5iV2tGa3B6SmhCY3BLVGwyb2w5SFN2?=
 =?utf-8?B?a05TZFhLUm1YejRaN0JIVEM5dkVkcDc3cGVEcGhiK1hVVTFyQkIzMjVxelc1?=
 =?utf-8?B?cDJYNnZuKzVadGlkNG5mTVFOZ250cE9TWVUySUJTODdGL1BGQ2p5VjRTU2hz?=
 =?utf-8?B?cTg0dHRiUE9JTFJjQ0dpZUpzMVdHc05zbjczTDcxdlJpTDhxcjZzdmdiKzRw?=
 =?utf-8?B?YUY5NnFKMjBiRnVTdkMySy9JeElhMkhVbDJRaHhxYVhYbytaMmZpdnNlQ3dL?=
 =?utf-8?B?NVZXTkhIc09Yb3VSblFQWEx6NHdvZFd2bWY5bW0rUVFwOXFOak8xanhiZUI2?=
 =?utf-8?B?Y25zSnc1WGhLNFJ2RFlZUFkxNzBVdmhJRG5wNkQvVmpYV2hONE5BRWJneEhF?=
 =?utf-8?B?SXFpY3RLWm5MVW9QWlJva29BOGF5MGswV1JIWjM1cDVRL0FndUV4MFJRdzJD?=
 =?utf-8?B?eUhLTUFsVHhvbi94WjhLZDBCRmxvRGxpcU84YmU4S01mTngxdW1SQjVyc1JW?=
 =?utf-8?B?T3kxQk0zN3JKb1pXNXVZNm9NOHlsS1RmejFxMkRuWkNhMUtOc3huV1FWWXhM?=
 =?utf-8?B?eE02N0tNbkVxQlV2TkhWV3VQa1lhRjg5VW5KM2tBMCs0ZUM3dnpDNXI1eFZH?=
 =?utf-8?B?ZSs1RFk4NnJpZ1NrVzgrQ1Axb3BqK3RIU0dSTTJ5VllTamxwVWczSlhJVzgy?=
 =?utf-8?B?eU9tNFl0TzdRTlVaUEh6ZGxRekVNM0tuUjFFSTE2cTEzczFHMFBMRHF4eHF0?=
 =?utf-8?B?dVA2ZVNiN2FmNUM4SFQ4TDhGMExjZDVTNmg3UGU3RXNCYURZTkk0K2g2cThp?=
 =?utf-8?B?b2cyZXJ4bXBwWUZKMXJORTFwV2ZZYmk4bjNPRXBjQ1pLZFppc2NlYTFCZzZy?=
 =?utf-8?B?eUhmaWRpK1c4ZVZ1eHlxd1AyL0E3OEYzRHVEVmhxZmY2Z1hwQjdnWWlnbDFG?=
 =?utf-8?B?cE96dWw0WGlKWFBFK0ZJR3BLSTdjaDdmWXdMS0hnMERPYmxEUGxVSlo3cktV?=
 =?utf-8?B?aGtZMkRwZGp4cHo5Qzk4N3pEdURsQlg3MURsVVdJeVBEYmVIYjBBdkU4L2Ex?=
 =?utf-8?B?UFp4bjA3QjFGaTEySnNmT281a01HUmgwdXV1NTNSMkl0RHU4QWxRcGpzY2Jt?=
 =?utf-8?B?SmwvZUpEd3duY2c2OTZzd3R6S0d1QUxTdG02ME53WWsrbjRzQmNQUGhSd2Vu?=
 =?utf-8?B?cFhYNTVQVUNQaHg1QTk2UE94MzF1bEUzZExsUzZ2bytPSFZMMFhhRi9nNHc1?=
 =?utf-8?B?b2tKc2tOWk9NZFY5V0xIclhYZlNrMEFFZUdjMGlqYWxGSlNTTWo2Wjdrb2VP?=
 =?utf-8?B?dUVKQnNzdHhOM2ZiM0NqOHpRSGV2aTFFZCtCeDFWNTZyQkU1U2V1YjgrKzhS?=
 =?utf-8?B?K0FBMXlncDRpVGlvQlFVNW15SExnQ21mVDFGL1kxcDVYRXRFZUJ0cC9OelVX?=
 =?utf-8?B?VU5uMzRES2FxbDQ0QkFhdWtMMkthaVQ2VG1jNWlTTmVxRGx0eG5qRTlpbGV6?=
 =?utf-8?B?ditKMnczMFZpaGJxc0pzS01USzVBMkVFbDFhSGFrazI5UGM2dmpZRkV2OGpJ?=
 =?utf-8?B?MlQ2bUhpSlRTTVNWQVVwZnBwWG8vaHhXRDAvVjBTdTVuMTVIb3NwVFQrYlpm?=
 =?utf-8?B?bVBYREs2eTFHSkxHUFI4Y2xyM3RmTjFHWnFMUnZjbXl1aUFjeHJybjRDMG1h?=
 =?utf-8?B?YXlnY1ZpeTZIWlc5QVIzNUhqUG0zSHdKL042a0xXZWlBN2dkTGo2b2NVRFlu?=
 =?utf-8?B?UXJ4WHVMaFdybjJvU3NxeFhoQWlrQWw3RldxeTNESC9lRFBzYXFUcU0vUkpQ?=
 =?utf-8?B?Qm10cFFpNUk4Yjh2R0x0eXVUNnN5MU1Qdmp2NmF5VzNQSVd0Tk1STVBWTmxI?=
 =?utf-8?B?clFZQU5mYmVsOENOY0kxSnp4L0tMZ3RGb0thakNrQWd4WU8vM0V1d09EbXd4?=
 =?utf-8?B?VUJHdEZzblU4dEx4YlFpeVNVV1ZlbHJOS0Q3cEpvQmpJa05KeU9QaGM0Sk4w?=
 =?utf-8?B?WHE1S3k5WnNzZlhFV24zS3dNWUZReGRLMUxrUHoxU0FGUkNqdzNzRnRhWVhC?=
 =?utf-8?B?S05VMUhzNXV3SEpIbUt2VnRzanZhU1lzQVV1NDVhRElTdU13TUNRTGVJTWJT?=
 =?utf-8?B?azU1TldFbWh0eXNNTUdSUVovVGpzbUU2ODFRSjYwMlorbzhQeFRER2lrVyta?=
 =?utf-8?B?OVBzblBBeFpzajdUM3VDZ1pWK05FTU1QN2t4cFNoWVVaN0Yxc3dHUT09?=
X-Exchange-RoutingPolicyChecked: ApxWI/8UInSJZIUbH5gF+k4TRVpNzDVP3udHYA/t8sbHiK24Eamkxqqn9Bsf1rRdBM8upaIK9N+YVPG+6Ac3VqEyoIcwytzlrUWJulKJNUuVK1W+UZF5v6zocc1lMGBfl8trdFSYgnCZuS0LszjX9SBudwvFpglI0gxUhm0N1dsGGou7ujLZC/8dil+lTzho5CVHLvjXfW64WqfT5xQ4aW7qs6DmSehfzMaicBlVTsISK8g0IYXi3DvH9G6DcRZALmiEHzIqm6r9+TTJgBlEdRXgZ4OZnjIcN2lJjxtJ+AJphUCTKYEzY2dLI9qAMePBMSF1erFY8+pnVv3/3Rv42g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c2033db-2b7e-4ec6-130f-08df59b3dba9
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 07:28:33.1500 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wvzrAjamKXT2AHtMS1MuqQniNhMnfFXfNoxj42DHKDYTMNlazngmMpYKO+Ju+1Nd3rcma41GP+hzH9RMgc8DOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9204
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


W dniu 13.12.2026 o 04:33, Patchwork pisze:
> Project List - Patchwork *Patch Details*
> *Series:* 	lib/gpgpu: Core library fixes and improvements
> *URL:* 	https://patchwork.freedesktop.org/series/181260/
> *State:* 	failure
> *Details:* 
> https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16308/index.html
>
>
>   CI Bug Log - changes from XEIGT_9236_FULL -> XEIGTPW_16308_FULL
>
>
>     Summary
>
> *FAILURE*
>
> Serious unknown changes coming with XEIGTPW_16308_FULL absolutely need 
> to be
> verified manually.
>
> If you think the reported changes have nothing to do with the changes
> introduced in XEIGTPW_16308_FULL, please notify your bug team 
> (I915-ci-infra@lists.freedesktop.org) to allow them
> to document this new failure mode, which will reduce false positives 
> in CI.
>
>
>     Participating hosts (3 -> 3)
>
> No changes in participating hosts
>
>
>     Possible new issues
>
> Here are the unknown changes that may have been introduced in 
> XEIGTPW_16308_FULL:
>
>
>       IGT changes
>
>
>         Possible regressions
>
>   * igt@xe_exec_sip@oob-exception-thread-enabled-sip@drm_xe_engine_class_render0:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16308/shard-bmg-4/igt@xe_exec_sip@oob-exception-thread-enabled-sip@drm_xe_engine_class_render0.html>
>         +2 other tests skip
>

Expected skips - xe2 does not support oob exceptions.


Regards

Andrzej


