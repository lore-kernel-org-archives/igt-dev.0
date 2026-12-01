Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F04606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dfdJ/6tF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 060ED88867;
	Tue,  1 Dec 2026 01:21:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4FD810E088
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087660; x=1827623660;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=pO84XDgaPFKuRf66a31zij3jowzC6/i+jndOoOg6wXM=;
 b=dfdJ/6tFKjw6WbabsuOz2Z+aEFX95MAaJSir1n8h9Rd3f6iOUzklrMY4
 YEO+oAmuquL3mMIvZh+EUlCRWo2OSoZGJNAtPW94QBTTZtgYMrMmDMUHa
 iN++mcSj6VakF+dJTxYrG8i583rfmtMD1edWlPeZV7UeY/GR52U+S2ZJs
 C9/z0OM9DB2wr7lOfgrCzTc8rmEa+tvUxYVXUdSt/0BSdg1pXRrDexhVK
 F8EVLIIqPIQ82iOwCgMpFQeYo7BWT1YkldtJTC55XErjr2j3SpEHKeb56
 KRxUz31h0FhxwkzMT0RNrrLNXDBPDm6xxoQLTkKHtkQuILi77gUJKPpWh A==;
X-CSE-ConnectionGUID: duzbsK4ETM69IV7gVDDAXw==
X-CSE-MsgGUID: d3jFcI2yQlOtDx5btifCiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4826941"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4826941"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:20 -0800
X-CSE-ConnectionGUID: rHDXTqApSV2IJmiCLa1qvA==
X-CSE-MsgGUID: HnzqL95OQOSek+X6ue6Q1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12886589"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:19 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.51) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xoJKHMHkzZlb110ijgLkUV762csz1v3mi5BbTj4qmu+n7QObYJ1AIkf3BKkWfXxs3feLwgLS3Xg1Dxcfr7TRYZLsGNsITB6Uig5ZQlh9u6Fu/+goPOYsxGEzKIBfVF09UqzLg/jReAplVhHhjzogh3HHVpmshISUBkTdCHsoXve6FaPq4HWBC2vJ3MICRkwlrX5a9H1Vx5mNXt4JZ0WYg/3FmFzIZa9CcIcdpiv1Oqhzhe9gxC6vvzX+n+2dg/6GzSxtxrXVIoaE0YaoswCUWkhvpTdNogsJjClWdwhMEzaJJHIFxeO5xG7/UsfAMLvbCOeUH5JuoSr37SICmPmSyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pO84XDgaPFKuRf66a31zij3jowzC6/i+jndOoOg6wXM=;
 b=KqoKWeR+dZGHPU91eCFAU52qa9CRVi6vH83YIwSwk8FJd5BaDFkBnaq0dvMbpqjoSG57UPbiee3WdDbcqYI6ybfmZR6l9AWIvj5D48BiLt4+kFPrXuEl1wjFOCtCwvZXIx2niQqAOgtmMf5yYOCWJ03mlwrj6hklTQjh0NBz7JJfvMq1sQBngQvbtoZ0k1kCHTLt9ZeSJBHa9eucJs4ttzT0RtbZ3rHAtxKWRfgXVK8kN5MCcqGxWd3IWlcDZQn8Cx489n8QsC8w0RjJPqplahGf7H5TlOl76EYLsgidoftKrMF/JQxVsh9MqIIi0twVsYodzHgKDcKIJUd05MYEXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:14 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:14 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: [PATCH i-g-t v5 05/11] drm-uapi/drm_ras: Sync with kernel c95c93b6e26c
Date: Mon, 30 Nov 2026 20:14:00 -0500
Message-ID: <97e054e354047fdcc4773e88eefc0bfd8a75cf33.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0076.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d15211d-7e12-4042-988c-08df4f486a1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261022113327099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: jYFzEWUD0QX7bEuVK4jSVuTtkDb0HNrk0CD4g+SWTa6JWFQ3dDLGGgOGeKA0kkFbvUkub3hpAvOVQ3Ee28DpwKyNM+yVP2/hr9kPbV2wsB7LJK7+iDsjwIpsfUDCYCC6EcL9lk/Agm5CN50e+firlKDewn3wPKCseQTHjQbgpGQMvWfFzPLlKZZpjJ6/OY5aL/ALgjsTP+l6KAuHrKd31Uk1LusWHOWuRxGIe+t0qNpGQ3G7D+akPWED5DXoKWwIJesUVix9wfdB2tYYfD3vrJH/rAiAjEIRWYkWeFWvUQsivoSWZ7aXjtSfP2bvuyf6BtMJB9fWI250scv3C57EvPqlc42wAJUQW5Z1v3/KX9gyn8TWxMn8Ef0wljPuBqDJyB0mP5wuwizsiQ/gI+1AGZRvSy/gq34/I92BMskqBe5O/oEjBMNMZBbnIhlSuMC5nLmcX6o11JndRMWFjM96dw/r2ckX8mC56O7bIUWRZ2XlUdHFEuXRUUh/sP/tbRTFjQX/fN/QbESqto6EXrcHnMaa/wSvfqZTC4gaYG7HfKQfUeFwynbe1gTInnmiWggVaJ+paIIuIzkZmmavU2x69NTY4fppFMwSXkOEYfRAIq++lUZn7d5YmHsxtLRjVlgOHETgINagnqcrv84lLUZBSrRjPHg10A4mgD4kZnGBUQU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022113327099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXk3WFVBZU8rUkhlUUJsWGloV0VWSElUaTFqSnVFaVcxRGpRUGl4YUplM1ZF?=
 =?utf-8?B?MXV2WW5pazFVcm9xby8zTG5pdmVLcDhhVXdTZnhZbFF5QVFzUE1TWE9zRVI3?=
 =?utf-8?B?MHZCZmtQYkFWS01WR3daQU9kazU5L0tZQzJIL3ZxdXpnUE9iTGZGQklDd3VF?=
 =?utf-8?B?RWFSWWJLQmRIQnVtVlVzQkdBNWM4OVcvUjUxaG4yaWowYThUMmtOb3VWQURv?=
 =?utf-8?B?SlplQzZoVlRZcmtsd1U2anlLTUZPbk1NNEhqcWtNaVI5S3Z0VUhqR2M3ZTVk?=
 =?utf-8?B?ZmtJcEdXUENrL3NhUlJzMk1DemYremRCanVTRnZHOVp2bjFFNWEwbTBXVWIz?=
 =?utf-8?B?OU5TNGFFVzBTVUZOMjliZUpXbEF4UWJ6MTVhWnNrQ2piVHpkblAwcUFFZVZ3?=
 =?utf-8?B?dG5nT01FdUJzZlRRNndaY3MzTUdnZnplRVVPNmltbUdzV2hMOUFlRWVrcXQr?=
 =?utf-8?B?Z3Y2YW9aYkYyWXkwQURHNW5pcjFmeTVSbURzNU9hclBubERWWjBVc1VvZXE5?=
 =?utf-8?B?d1pDRW80NUFtQzZrUjRNMmtNcHJ0MkNWNEQyLzJaUlUxY25lMGNhWGI4RGlP?=
 =?utf-8?B?d2VKYkZUdFo2M3VCcEhYaHNGWGthVGxxbjNEaFlhVG9pTThSeEdLZ3J6U0du?=
 =?utf-8?B?SmFsNzhsb0tkWHNuQm1lZmpDb0puTGNNUW4xWWVzd3hoQjZqek0veWZ1cWh4?=
 =?utf-8?B?NGpRdTkxaTNWTHQwM2ZCR3RodzhOdEIycjU1RUF1YTFYT1BKbE5mRlIxNXJm?=
 =?utf-8?B?ZklXdWg1ME4zNGNMNXAraHZQMlBiN3RCb2tLZXBqK2xvMXZyS04rc1BGcVdR?=
 =?utf-8?B?VnZSblZpT3M3eERMOXhZWU9oc1YrcUhpeFJ5VFlUNkhxb2pET1lRdmZ5QlZr?=
 =?utf-8?B?Q2p4VEd6ejFtcStuZlRRWEV0VWdkV1hieEdHVlJTb2tmUEJ4UGt0T2FldTdO?=
 =?utf-8?B?SThsUm8rcForT2JNVHhlVE5jTU9UVDZWTjMyMlFBbWZoeWQzWStORDlkU0FP?=
 =?utf-8?B?UHNnYlhTMUcvS3RwNEFYTGVEcVRZbkxESldab0FyM2swaVV4OFJCSzB2aVNQ?=
 =?utf-8?B?Mk1Fb25qZ0FlWXJsVFJRdkFJeVBFeWhSaVE4eWp2b0pGbURVcVhCeXI4OU1L?=
 =?utf-8?B?SUpvWGYzZnhaVCtxSjdqYkJ3c0VBN3NtZ2VsOHF5TjV2Q1FCNWM1b3lVV0h6?=
 =?utf-8?B?emluZTFSYmtGUUl0VFdldlc3alRrOUZ5anYvakNxL3BmeTVpa0dRek5hbFVY?=
 =?utf-8?B?c3JDN1ZFVDFEdGtId3oxNGtsUGUrMWx1a0Q4aGtMcFBqeWx4Qi91NGdRRXRw?=
 =?utf-8?B?MEtPQkxDMU9hMzhBVG5CTkQvWjVubXRCUzB2Rnk1aERJZ2h0dVdIVzhtamt1?=
 =?utf-8?B?Yk1lem5WSHdoQVB4eWVFYzhSVklxbmFUWGYvMUQ2RWxlQlI0TTNoTHBVM2Rh?=
 =?utf-8?B?QmhRUmtVQVJsUC84QkNJYnJLdUt0Tk12VHdrZUpxajk0QmhRZ0MzRDBNbE1p?=
 =?utf-8?B?dVZPN1RLa1lySGxqWXFKby9JSUswajR3L1pmMUczc2wwQzhBeVRGQVU3ZjBP?=
 =?utf-8?B?ZmxkZG05bUNyUU5Ba3BpYXl3bDNPUUZnRDdVMkM1WmM2cXhyaWhUMDlrZXpB?=
 =?utf-8?B?SFJtamJTblJwMTAwZ0grbis2WXc5S3c0SzZ0RlA5U3hWUVRKZ3o4WC9JNVZ4?=
 =?utf-8?B?Q3JLOFE0dmtjak1zN2JvaFV2WHc4aVpXSE03eitoaFFqSDNkeWZWU1Z1R3RP?=
 =?utf-8?B?YWJkUGV0QUMybXg1V2c2L0tPcTFLeEdSVTJWYVFJcmFZb1d1K2xBK3FTcC95?=
 =?utf-8?B?dDlyVXdWSS9XS3N3Z1FhZ1QzRmptcWdGNGNnSE5abDlJK0xPd3Bjc205KzIy?=
 =?utf-8?B?WTFPQ2N2MExCbC9STzkvamlaSzkyTWpJSkM0bS9wSlFoc0g0MHlLZDRNZVhL?=
 =?utf-8?B?YmQ5OG5DN0ttZGlQYW5oOXIwVjZzdGMyUmxueVR4VFpjd2pDenN2SFg3TSs3?=
 =?utf-8?B?RHN5cEdVdG1TZVhmaTZweHRYbEF4VVgwK2Q2MXIwR1laRWJGUGVhNTlDUy95?=
 =?utf-8?B?cExxMTVQa3Yxc09RQ3lqRWN6SGoyQ21WcGhYUUZOdS8wc3BzZm5UZ0tSd2Qz?=
 =?utf-8?B?NzQzQTdYbUxidFNhU0JQNHpUNHhWR05ScUEwekNSMTNaSkd0MDBaQVV6K3Z2?=
 =?utf-8?B?MkJjODFkMmhCMDVVbEdZb0ZxWnF2RnpGd0RoR3ZqbXZ5N2ZCaWFtUlpJM0lB?=
 =?utf-8?B?OUhBbENTM09SWEhSc0lSZTIxS0VaNGk4RnFRUk5qdE5rN09DQ0Q4UXpSS0xu?=
 =?utf-8?B?RnpnTjhSSzcrdERYTVJOOUlHb1I4TUtXbERWUk1jRzgzUmhPazlIZz09?=
X-Exchange-RoutingPolicyChecked: b/LtvcYXBruMg3/3wIvdAgeXmUkw0xkvMGiWYdX45GdmTQ30CZk2E+o6LXbrUvSBofPk0+iI1Dq3SMk/dW/tO//gXJhlvhsKOIpUnKcrzyMPDUYKNvRb/RgnNahX9YYPNCDqV5TjqiHmmKxaGZa2xDgRjNdKLG7abzw77Gb3iDq7JkmAFIgEqoqGSA6ikdwZrPrngeioCjb9qxBYoSB9qQIvehoV3qh2by1cd0a2ypG0s6iymrf3mG+UUPtMe7pOXaixQJbrI34PQvMbW34aDZXw4UN6k+2HRVK/ZCFRUtqs21Pvi4uqsTqzQB21g3vae4Nt/0CD/UlwjW8DUly4dA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d15211d-7e12-4042-988c-08df4f486a1a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:14.8065 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 33/oMRVFveT7P9wSCZq8DtTht4PsyzA+AjFrxq2PEIxH/TJgvtBMToOrF7NeL9T9iB1t5oL5sJDZft5urami3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sync drm_ras uapi up to drm-misc-next commit c95c93b6e26c, this will
bring the following change:

c95c93b6e26c ("drm/drm_ras: Extend DRM RAS interface to include
telemetry nodes")

v3:
 - Generate the header with make headers_install (Zack).

Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Reviewed-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 include/drm-uapi/drm_ras.h | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/include/drm-uapi/drm_ras.h b/include/drm-uapi/drm_ras.h
index 54a4cf2e4..71b342bc5 100644
--- a/include/drm-uapi/drm_ras.h
+++ b/include/drm-uapi/drm_ras.h
@@ -1,7 +1,8 @@
-/* SPDX-License-Identifier: MIT */
-/*
- * Copyright © 2026 Intel Corporation
- */
+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause) */
+/* Do not edit directly, auto-generated from: */
+/*	Documentation/netlink/specs/drm_ras.yaml */
+/* YNL-GEN uapi header */
+/* To regenerate run: tools/net/ynl/ynl-regen.sh */
 
 #ifndef _LINUX_DRM_RAS_H
 #define _LINUX_DRM_RAS_H
@@ -10,11 +11,21 @@
 #define DRM_RAS_FAMILY_VERSION	1
 
 /*
- * Type of the node. Currently, only error-counter nodes are supported, which
- * expose reliability counters for a hardware/software component.
+ * Type of the node. The error-counter nodes expose reliability counters for a
+ * hardware/software component, and telemetry nodes expose an interface for
+ * reading and writing telemetry values to a device.
  */
 enum drm_ras_node_type {
 	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
+	DRM_RAS_NODE_TYPE_TELEMETRY,
+};
+
+/*
+ * Bitmask of access modes supported by a telemetry field.
+ */
+enum drm_ras_telemetry_field_mode {
+	DRM_RAS_TELEMETRY_FIELD_MODE_READ = 1,
+	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
 };
 
 enum {
@@ -50,6 +61,18 @@ enum {
 	DRM_RAS_A_ERROR_EVENT_ATTRS_MAX = (__DRM_RAS_A_ERROR_EVENT_ATTRS_MAX - 1)
 };
 
+enum {
+	DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID = 1,
+	DRM_RAS_A_TELEMETRY_ATTRS_FIELD,
+	DRM_RAS_A_TELEMETRY_ATTRS_FIELD_NAME,
+	DRM_RAS_A_TELEMETRY_ATTRS_VALUE,
+	DRM_RAS_A_TELEMETRY_ATTRS_STATUS,
+	DRM_RAS_A_TELEMETRY_ATTRS_MODE,
+
+	__DRM_RAS_A_TELEMETRY_ATTRS_MAX,
+	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
+};
+
 enum {
 	DRM_RAS_CMD_LIST_NODES = 1,
 	DRM_RAS_CMD_GET_ERROR_COUNTER,
@@ -57,6 +80,9 @@ enum {
 	DRM_RAS_CMD_ERROR_EVENT,
 	DRM_RAS_CMD_GET_ERROR_THRESHOLD,
 	DRM_RAS_CMD_SET_ERROR_THRESHOLD,
+	DRM_RAS_CMD_TELEMETRY_GET,
+	DRM_RAS_CMD_TELEMETRY_SET,
+	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
 
 	__DRM_RAS_CMD_MAX,
 	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
-- 
2.56.0

