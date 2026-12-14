Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06299606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JH85i+kX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B053410E0A8;
	Mon, 14 Dec 2026 06:15:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2068710E0A8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 06:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797228885; x=1828764885;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=oTwkXT5Vc7oH84oa21FlCpRTeov7XlV5i1FJSzl0kSM=;
 b=JH85i+kXU+sKJmD/1lSjCfHYl3WKNXn4x+LYKU/2PtSveNIeSCHMr4/R
 8LQj34cn9HWBR2qW4tyz15GRiEnk4ZFKYp9cNHc3ZEHwDD7RVT28HAqpN
 fXTkWCLI0dCdVIU15GHSJvU1ImS3Q/T0G7LExrS75AdSXZw5su7rAAKD9
 uh/D1PYLxe4DFIhVhUc6g+wU9frJLq73eKW1CdWzi/LDTNH8c6KPWfuh/
 ox6R2EZV7fpUGkQ1+hnqGsWmKbCSNiK11zWrLym1ySznRTpJqQF+4e3Nl
 iFajd0cyldz7wxGmLKxph+6KEBRxHp8iFIoHYHDIKJyhNF5dr7prmCoII w==;
X-CSE-ConnectionGUID: rez/27bASw+5R/aUxWL+wg==
X-CSE-MsgGUID: RfjHdkQpTRK8+r6NYHld1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6112315"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6112315"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:14:40 -0800
X-CSE-ConnectionGUID: DUfXwFkPQMOLI0C13tUntw==
X-CSE-MsgGUID: RPvK14VkRdyiR3UJKxGuuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16687304"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:14:40 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:14:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 22:14:39 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:14:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hwAPYoaBuHK1b8D3UzzSzyEG2Mc7CDeYb9RsoegcYymYjfE7mUZ/rbaoxNvfhoq3gcqZPD1eIjDa95+9kZxro0FkijCPmRIocHEHklw1qL3AAExFLpr5TckshqqjkmGkM98mLbnDsPk/6zP1nxmHNk6sgAldzngcojvZQMxBnwS5tHe7ztdHtkkwnjy/GpniQfcPwB+2dEE1o65IIfcCW3473wBuzgEtue3fPO2dGbr83FL9xoTLIkoWGGtD+2NHnYHbqLVadYJZQsz0jHtkaRr89vWXg6HkR2Z8ZSbMk6ip3lazNR18uV7frCDAh0RIqL3VuajH+a9OChpOT6mx6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oTwkXT5Vc7oH84oa21FlCpRTeov7XlV5i1FJSzl0kSM=;
 b=ex9RM3xUTC9N6fMuvX7pRn32VX6SwtQ8ybvQEpGHpaX6EGQ6U9UjH5ZQjDxqxXadmo8GsREpBS8y0y/Z2Pem/hD16un4xkeR+1d0hv4ZLZw0o5iO8Ua6/rhT9FPERwI2Qp1jJMMMytMt8ptnEh4gT/ApGPSbwO0DP9BufdjHP1wcHtNIAVNux7095vDG4muk6F9sbPvw4T/HXnstxJ1v/8zIxCKuaqZRjNaJ675C9podUfUY9agXEIs/nlDiCq9+nN6yhLW7YNoWWDETA7VLA1oMKeM1nJ0s2yUO90QMMwFoTxg/ZXWKJ7ULGFaeqUxiz84/we8UpnQZfS52780HvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9205.namprd11.prod.outlook.com (2603:10b6:208:573::7)
 by IA3PR11MB179642.namprd11.prod.outlook.com (2603:10b6:208:61f::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:14:36 +0000
Received: from IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe]) by IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:14:36 +0000
Message-ID: <6198bb03-061f-47f2-99bf-3ab2fed2142e@intel.com>
Date: Mon, 14 Dec 2026 11:44:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/8] tests/intel/xe_oa: Check vm_ops->access on OA
 buffer mmaps across unbind
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
 <20261210231855.363995-15-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: Shekhar Chauhan <shekhar.chauhan@intel.com>
In-Reply-To: <20261210231855.363995-15-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0321.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::19) To IA3PR11MB9205.namprd11.prod.outlook.com
 (2603:10b6:208:573::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9205:EE_|IA3PR11MB179642:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f8ae625-0ae0-4b7e-c6d5-08df59a98708
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: qXgbLYDsIFPAzbjWuNUEj6fSNDMh5wy2fDsUdYymmi1qlYgG2EUY80BjOxZSRXWqmwX7o3/vjFWUDofLZ/0qtPwUu5QR4GrotpZwwEz7T5oCUzbtJaKWW284d7kxTrT8qmkn+5qZ9HzNL57Mu2kHNExnIPBoOQmghO+BgXw2zX8rYRGQoS1cfStbpVgM08XdypV50KRuq5NfdzJcL1VPaXlEmKKYTH78w+qX6y1R78xnahTCqHRt4QNHaAg5Zh5veyt3NpkZ9908xIl4EFuihMzOZGuhRC1xqpsFDT+4FHZdZMUtISS7TWhLnCnH+Td2PrulJ3GjBK9XpoKBisTglU5N2mUodExHjYfMUxWW8AJwSGnWDnfIxjORG6p/CerfnKG8nnbE0O84sr7ImkazpXCM40CrfW8T90PKNsYbekI2w4KwMM1O2QQJPd/FT7nIOPqOH326rEWFD//+W5v/r48MG7pcFZ0eGWtxQqZJg6Vtll2xq3MZ2eBvv2BAiqG4jMl5rzos6CqFQaIo+lRizF0yRXG+08CMrbxZZNp0mFgyrDM49fmQRkdwkS6XE030mtOkkpb/ulU1IDveeW09tG/W364MqDXuFHBIgGopwyBk6Dx3llEWYrUv1M8Ib7w2d5cugNPFyQr24GIN49f23/RA1VCoOtb3WfVYyKFiVxk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9205.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V1Bsbk9FeEdtbUd5VWRwaWlteW9CSDJNTFBGbkg5ekN0bFMxYVRaRzNpVFhC?=
 =?utf-8?B?Vkk2K2Ria3VUSHNvaUh1TlZzbzdjY0NaUm02ZWNkeVYrSmxUZkQvQk9GOXZT?=
 =?utf-8?B?ZVl2NWJ3SE42TGordGFyaC9NaHZpWXpmYW9UeVBRNWVxWUVXWEwrWSs5TG5K?=
 =?utf-8?B?Z0NYMk1IeVkrMjhkRkR4NTJwT2ZaOXNJV3I1dE9vM2Nydk9sM09HWXpzWW5S?=
 =?utf-8?B?WXY1OHBaRWxlbnJVaVJ0bjQ1NWtzaUk1ZjB6MC9WaWZXbDNRTy9GSUYvbVhX?=
 =?utf-8?B?ajl3VFBpb3F5ZDlzY1pNZWVGV01CU3ZzS0drMWNJSzgzbUF1SWFEbnpjSmw5?=
 =?utf-8?B?UjhtMFBWQUFkaWFveGxpeFBFQ2VyMkEwWURIcnBvY0FkNWN5eUpCQk9KcXRr?=
 =?utf-8?B?S3ZFb2ZqTW1xNElLQUI2dXZ0M0NHajFRME44UVE0N1UrcWpodTlON3RlSGs2?=
 =?utf-8?B?Q0dxQm9ER2ZzYjF2ZktrbGFXblM4Qksyek83OXRSMW1Rc3hkRjNvNitTZ1A2?=
 =?utf-8?B?WWJBdXpzVUQvb2NLZndOQnZaNmVRNldYWHBkMVJrMDE4Q3NRQXlNNDJTVmJE?=
 =?utf-8?B?cjBNOWE1TTZSa2dzNkw0TndwUmFjRHl6bk5tUVAzTjBXNk50eVdoY003bDhq?=
 =?utf-8?B?T2JmY1hqTXFwN1c3Qy9aRU9nZzJOeFB3ZUo3Uk5ibDVucmd2YlZrNlJENlY1?=
 =?utf-8?B?M3JCK2tDMk4zWUVCQndLbHJMZXgzRHMvMlpOeHQxRHVwd2ZwcVg3UHhwQjRo?=
 =?utf-8?B?WTNkS0JYU2lHTTM4c2YxWk9vcEVhVUxTS2NDZWNSUHZqdEgyTVFkRnFRS3Nr?=
 =?utf-8?B?ajZFOHFRNUpDYjVZUlhSS3IzQmVMQjJXK2hBS091SFV3RlZDZE43Z285eDZa?=
 =?utf-8?B?R001V3gwRDVmVnloN1RLWmI4UGVyODRlNVpTSzAreDJaZ3lhd2d0cDJFQXB2?=
 =?utf-8?B?aEp2cUt6TVRSWWZZRkx4cnRVaWR1ZklodXdCK1RnT25UbGM5R21QT3RuaXFZ?=
 =?utf-8?B?K2VNVExpckh5cGJXUUdxRk5PQ21CN013NUIrNUM2TVU4eUZOSGlxR053OHNL?=
 =?utf-8?B?TWJidm82WDlKL0EvdEJwMXYzUGNraU1OQkZhOHFuajlPMldRa0V5NG9NamVL?=
 =?utf-8?B?amNWWTZqdWdkaS9JZGVpdWIxYjNuV29RMkdqV1dTMjRxNmdDOUVrV0hMUnZC?=
 =?utf-8?B?TGFYVVhUMEtqbDFJZDZ1M1Q4ZmJqdVZmZ0xZMWgrZjIvODNTd1ptVW85T0RX?=
 =?utf-8?B?bm8xWldqRHQ5T0VvR09BcEsvSmVEQXB0QTB4akpQc040L3NEZzMreS84Qyta?=
 =?utf-8?B?bWVHVWxvNEduZjVSRWtSaHlLKzdMaUZ4WExQQVpVMExKMVB0VFYzRVFNSytX?=
 =?utf-8?B?OGJxM3BtVWphSlpCS0FmcHd2Q2xXTk9MR1o1amU2cUZ2dG1tUUI3dlZQRVN6?=
 =?utf-8?B?cXJBeVhUSGxRQmVpN2hLSko3WXdlZlRoMko2ODlXNXFFNjcwMlcxZzdJWWVw?=
 =?utf-8?B?RUhmVW9saUFHSTkvR01Fa1BoVGpyYmNPVGRyZmJzMjk2cFBQZHZlRVpETGwv?=
 =?utf-8?B?ZEp1d0k4R25OdmtJZVhJdmJSL3JNNTl1a2JzWm9VaWxyKzY4TnNta3QwWVdU?=
 =?utf-8?B?YW9qVTZBWEU5VlpKSVltOUxabWl0MTJxQWd4cEl6dDNMWVo0YjdoMU1MTVdX?=
 =?utf-8?B?cUVFNWlCbVVkMThSa09tekV5TVhxa1JQL3dzNmpmbHZJRXF5cW95YXVYWG1S?=
 =?utf-8?B?YVFyNlQ3U0NQOUU1TkE2ZjAzY01zdTEzeHZVNlJ0ZU9ycTRmb1ZlVEpuTzhi?=
 =?utf-8?B?QSs2Yy9seG1TRnVtTCs5UUdma0pSYkNOdENQdWRNUUFwSUdZQzhsZi83SitC?=
 =?utf-8?B?SW1pc0hrQjVqSWZPK01jNXFHTVlwWWlOVkU2VTJmOEJKNG8yMUNWVnNWVUx4?=
 =?utf-8?B?TGRKWkVZY3pMQnF2Ly9IcjJ4L2xHSHJCMnQrUjJCMjBic2ZJd08vRnF5WjdV?=
 =?utf-8?B?TTE4N0ZDZ0h5SlNLYUFWREROTC85aEJuZ0tVMnl2YS8veVlUUDFNaG5YQTls?=
 =?utf-8?B?d1NMYkk3L2owckluTC9acGZZMlZ3K0tlWHE2eDBRUCtOV3cxWHZvdncrVE9L?=
 =?utf-8?B?WWhjQitqbUw4YmRidXBFTStHYmltZWRPS2thbGwvdWtDMmlpWnNNbjBnd2I4?=
 =?utf-8?B?NnhsQzFSWGVWYWFDOGtieEU4b1p4MW1rYllQTHhiTE5zL1ZpVjRCeE1QY05T?=
 =?utf-8?B?UHBBMFVYQS83dHU1aW42NXUzaTUyU01rMEpzYk5pVWhoNzFSWUVPZlRPazBN?=
 =?utf-8?B?NHpxUHdTNWExeFpvZE45VGdXdDBPcXRUay9HMVQvQUsyOWhFMm8xZmxXdFRP?=
 =?utf-8?Q?sLuw4jV8+l8Vgorc=3D?=
X-Exchange-RoutingPolicyChecked: l+c8X/FN1t5WiNkqlcdiXCnLLajqp6ti5Lk4qIm6Np5xLb0H7T77r/Q5MeJkB8DUKzxi+Mku+i3iJuPPE+aBPMY/P28Og1XWanNmnQwyTQoT37Ciz94G7pt8Q0jxz7f6+jHcAxIVxo8gduTHNNIfiteBlFZf56kisoHJOkjIzCikHH0rknE3U0rv7yaynTBezQSbnrNoXJytfhiF66hi0l4HKAqB348wk3Alzd+C1YUOdo1q38T9HcGO/ROWTTEznSe7IkYJQ/qaSGc0yaQChYpSpznAnYwIthDtx9PpTQg2yjn5R2ZJxlEve9iIpMGXZq1eOvDCwqA29BbTxaUgYA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f8ae625-0ae0-4b7e-c6d5-08df59a98708
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9205.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:14:36.3606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FSzDjCg9AshV0vYPx7t8OqaASWneovTjxjh6Dig0/+gvKDfOw7wvzNtdYsk3I8tOmPnkPYjo93b5Qq7kQXzMg0VEYQtJ9fDF8JMzGPU0RsA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB179642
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/2026 4:49, Umesh Nerlige Ramappa wrote:
> The OA buffer mapping is VM_PFNMAP, so reading it through
> /proc/self/mem goes through the vm_ops->access() of the mapping. Check
> that this works before unbind and fails with EIO after, since access is
> refused once the device is unplugged.
>
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
LGTM,
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
> ---
> v2: save errno (Shekhar)
> ---
>   tests/intel/xe_oa.c | 40 ++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 38 insertions(+), 2 deletions(-)
>
> diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
> index e4b63c982200..cd4d694ea5f6 100644
> --- a/tests/intel/xe_oa.c
> +++ b/tests/intel/xe_oa.c
> @@ -2831,6 +2831,26 @@ static void probe_stream_after_removal(int fd, const char *when)
>   	igt_assert_eq(err, ENODEV);
>   }
>   
> +/*
> + * Read through /proc/self/mem. The OA buffer mapping is VM_PFNMAP, so this goes through
> + * the vm_ops->access() of the mapping rather than through its page tables.
> + */
> +static ssize_t read_proc_self_mem(const void *vaddr, void *buf, size_t len)
> +{
> +	ssize_t ret;
> +	int fd, err;
> +
> +	fd = open("/proc/self/mem", O_RDONLY);
> +	igt_assert_lte(0, fd);
> +
> +	ret = pread(fd, buf, len, (off_t)(uintptr_t)vaddr);
> +	err = errno;
> +	close(fd);
> +	errno = err;
> +
> +	return ret;
> +}
> +
>   static bool mem_is_zero(const void *vaddr, size_t len)
>   {
>   	const uint8_t *p = vaddr;
> @@ -2868,6 +2888,7 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
>   	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
>   	uint64_t fmt = test_set->perf_oa_format;
>   	struct drm_xe_oa_stream_info info = {};
> +	uint32_t val;
>   	int n = 0;
>   
>   	s->oa_unit_id = oau->oa_unit_id;
> @@ -2899,6 +2920,9 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
>   
>   	/* Fault in the mapping while the device is still bound */
>   	(void)READ_ONCE(*(const volatile uint32_t *)s->vaddr);
> +
> +	/* vm_ops->access() works on the mapping while the device is bound */
> +	igt_assert_eq(read_proc_self_mem(s->vaddr, &val, sizeof(val)), sizeof(val));
>   }
>   
>   static void unbind_stream_close(struct unbind_stream *s)
> @@ -2931,7 +2955,10 @@ static void unbind_stream_check_live(struct unbind_stream *s)
>   static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
>   {
>   	size_t page_size = sysconf(_SC_PAGESIZE);
> +	uint32_t val;
> +	ssize_t ret;
>   	void *vaddr;
> +	int err;
>   
>   	igt_debug("[%s] checking stream on oa unit %d\n", when, s->oa_unit_id);
>   
> @@ -2944,6 +2971,14 @@ static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
>   	igt_assert(mem_is_zero(s->vaddr, page_size));
>   	igt_assert(mem_is_zero((uint8_t *)s->vaddr + s->size - page_size, page_size));
>   
> +	/* vm_ops->access() on the mapping is refused once the device is gone */
> +	ret = read_proc_self_mem(s->vaddr, &val, sizeof(val));
> +	err = errno;
> +	igt_debug("[%s] /proc/self/mem read: ret=%zd errno=%s\n", when, ret,
> +		  ret < 0 ? strerror(err) : "-");
> +	igt_assert_eq(ret, -1);
> +	igt_assert_eq(err, EIO);
> +
>   	/* New mappings are refused */
>   	vaddr = mmap(NULL, s->size, PROT_READ, MAP_PRIVATE, s->fd, 0);
>   	igt_assert(vaddr == MAP_FAILED);
> @@ -2986,8 +3021,9 @@ static void unbind_rebind_recover(void)
>   /**
>    * SUBTEST: unbind-rebind-stream
>    * Description: Open OA streams with mmapped OA buffers and test the effects of unbind
> - *		and rebind: streams die, mmaps read a zeroed dummy page, no new streams can
> - *		be opened on the removed device and the device works after rebind.
> + *		and rebind: streams die, mmaps read a zeroed dummy page and refuse access
> + *		through /proc/self/mem, no new streams can be opened on the removed device
> + *		and the device works after rebind.
>    */
>   static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
>   {

-- 
Shekhar Chauhan
Linux Graphics Software Engineer
Linux Platform Enabling
Intel Corporation

