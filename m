Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53737606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i+TilFVV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09DAB10E437;
	Fri, 11 Dec 2026 22:39:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E770F10E437
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 22:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797028696; x=1828564696;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Q76W+atj8jIQdG26IPtYbRajxNc3wO2EC9a67tL5RK4=;
 b=i+TilFVVSTvquekP+2yCh6lTh6/wLnpQ3PPQLNk297y+NYizO/IDBZ44
 WK1oYpZO/NW6GC7oJFl/xBy8OIoCjg4cKCf2QRQjTvFvwD8D6I9RxIJ49
 h5eUnuZGn837sXicFopVJ2NRSvgpYKrmUHfa30MbigtKTsTaSsARmicZ8
 pJjoK7IsZerj5AYrIFb8w4yeTaBGnK5hoe1H/POb4885c5O3+u2pQC4Ng
 aFTcgEuzzbmE6d93uUrpwA4OC3C4KYiFdP3Z2fniKW+jV3yC01uIvUw6g
 l/QVbOGb09GcpN0CeHiqb1UPTGomj0xHWL1rnDHCnz1GgOv9ngeshSpVV g==;
X-CSE-ConnectionGUID: dxpsvjNUTqCTdpyY9+PeRw==
X-CSE-MsgGUID: tvDR3QH9QsqoVQ1SVHUI4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6038860"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6038860"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:38:16 -0800
X-CSE-ConnectionGUID: Ed1OrtFlSx2HiIxr6DXDQg==
X-CSE-MsgGUID: KrEQD5k9QkS3h614bMAuAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15767376"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:38:16 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:38:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:38:14 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.19) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:38:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AQoRSuwVvnJDa3XVregEdtK0F/DZz7wBYxvHkawMdTK65f/hsWVAMd1FbFC9hASOjBriW+Zy1QdEr6JFgpsCL51fK+Nq50APXLF9/tBea5fSgCEsht+6esKAzlH57WoKkhfLahVtb0DA/XrUwt/1bpPmv4gQQF70aymlqsuQvaGKVgVRcFgtJEy3Q5BUBJLPwAKJet+k1euzDWTsEaKoIz5/V/b8wqotwwlPoODYZbxC+nSKmfxMmEb4PF74Vy92PkcG5hywFSYXDmZvrL83onGgQSUosO25g5hJDVFs8/Zt8YTWDdguZUp1hXcpMpHU8XJAqPKmmTYUDRZsOuA5jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q76W+atj8jIQdG26IPtYbRajxNc3wO2EC9a67tL5RK4=;
 b=gIK52Nyz5I+Zqczf4XSfPQsXtqcgCb7wroQHIE6Pp3wieawrtUcZ1JOS9q2poyo+zbLRXECLIGhNryvzJ11O8YA3xc8np1Ts/6uhFWxegWMhaVn/tgZw5FwdvoXBFhNssGMh/IcCrgZW26D5u52VBMm1oCe9UJyY4Js5bh+R5suIo36c45GNS9Ax5ML+HskT3QiCvjfK4TtSNhR9AFiuzLiH+r1dSavHrRfQGRBbqJ1E90OmYAMttxy9P6JVy73LJQdl7HLCcwraf89eFeLl0VnW1604sYXFgPVT6g092hqOdV+EKah2P91DndvAffAUdWwgIESiHfssackowF28Bw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8014.namprd11.prod.outlook.com (2603:10b6:510:23a::15)
 by CY5PR11MB6319.namprd11.prod.outlook.com (2603:10b6:930:3d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Fri, 11 Dec
 2026 22:38:06 +0000
Received: from PH8PR11MB8014.namprd11.prod.outlook.com
 ([fe80::60e0:691c:df6b:54f1]) by PH8PR11MB8014.namprd11.prod.outlook.com
 ([fe80::60e0:691c:df6b:54f1%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 22:38:04 +0000
Date: Fri, 11 Dec 2026 23:37:57 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v2 3/3] Use ARRAY_SIZE() instead of open-coded
 sizeof(a) / sizeof(a[0])
Message-ID: <axx1WgGzHXInanNt@kniemiec-mobl1>
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU2PR04CA0086.eurprd04.prod.outlook.com
 (2603:10a6:10:232::31) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8014:EE_|CY5PR11MB6319:EE_
X-MS-Office365-Filtering-Correlation-Id: bfea45dc-bd15-42a6-d133-08df57d76b36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|10067099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: u8K/xzmvKumenO9g4dJQHIzBAu4D/2tqgA72TxVBzikHH3mKeI063b3kWM8+nOt3u99K3yXI5ggUzAlMN4sRVHIjim6iHIDUyz8NrsgcVpQhPXyf7+N+362CS2pZxXrYPBQ1bqwH8y4WXzRz3JeQD9jCqXEu3NFDjwNmspAq0BbKDXBTJnUPhxTAghgoEklB0EUnm6WS/F1sYeDavJlsQBg+P3rEETDAOtiDVeQ9jaowjnD+sfvoOova5TquiWSqi9lt8ZWQr2/x03SPe0pw/5dO1NWeOHEmeQsduW2MbRrbXUzM9XDcgodlafvHyTY1m4qH83jfDFDq0ClVY6nz80qybjqG1jRoDN489zzmr+mwv8lhCezMNveNZblzmwZ+pFer7MVNJ+HuafqzvmnXe4hHlAmwx1Z4E3Il5Al+64Z7/vJlfiFzp7w8jnSiAYkVpbqvI5FDa3RzfRbQnLrL51zathzAxUKBDHuCTjpzWbYmqa+Ofd2YlHosmKX2dl10tPfgwTG38mTS4ZiBfPjR2qze+gkg8QE0y7dztzvwYdmbMUcWMiCnlvYD8kYFtpTZjS4h/rGatGv2+98sD/hQjCh1FamLEK/5S/I6pCKA33I+shVVRdMwScX4Vxje6LIceo+i4PpaG5qLquhcUNXCm5DjYOR+uVXFVqUQ3rcX5Ho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8014.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXg3U0NkdkZDLzc5WStHU1NtVTRpQW9BbnRTTlp5dHJBVkI2VnV5S2hkQlE1?=
 =?utf-8?B?VVFCeGM1UnZZa0ZQTXpBYURsTFBSMXpVdU1hZTczK3I2SG9FUlhxWVVud0cr?=
 =?utf-8?B?dW1nbTNVVjFlOTVuNEVjRTh0V25Ld0NYTTBMZEdEeDVNdHBsTThldUFKdW1p?=
 =?utf-8?B?MTVMVjZmVThQajVsaklZb2dOZW9RVVNhbjJ0N3dYVmFubzEwMFZTZGpsZnV0?=
 =?utf-8?B?R3cvdi9HYVp4WUE1dmNrNldUOWdNVG9mNm01RmozbXA4cHFldTRmNm1PM3o5?=
 =?utf-8?B?Q3lWc2xjcDdQWDBDZ0dXMVlJQXk4MVFRVGFHRDRaM1YxelNLSGFuVVRsSDF0?=
 =?utf-8?B?dU90OGR2Vld2NytkUHRTSDNFZ2lFMkJ2bC9MQy8wWGxXV2tKZHN6b2RqR0RJ?=
 =?utf-8?B?VGpJQjBzZ1NrUzBWb2w5UXBWYXVXdEV6SDZNR3EveHhHSzQwaEVSTW1JUXZm?=
 =?utf-8?B?S3FkZzAxRHFQekIyN0lPY056SDQ4bFZ1UFMwMDBtVnBMc2kxeVpwOC85U0ta?=
 =?utf-8?B?MUdrdzZRdGljdzE5OU0vMnk0ZDZuWDJleGJtRTM0NjIrdG1NMTZDYi90QXZt?=
 =?utf-8?B?TldpM0Y3SHRDcUhCUEYxMlZOM3ZhV2p3NkZ1a29YYmJNWmFlMFFNTUI1c0N1?=
 =?utf-8?B?NnpDUHN1OXF3dllHY2g5NWIyYU91WWdJUERuN05kRncvRUord1lZeG5ub0VX?=
 =?utf-8?B?d212RU80MlJpSDJtRm4xM0NuR09qODc5YXFjODR4L0VxeHhreFl5R2N4N0Ex?=
 =?utf-8?B?c2NqRG10OFp3c3pubkpLcWhKaEVGc2JFYk1yUDRxcVQvT2Y3YjVTM0tYSXNB?=
 =?utf-8?B?QngxaWtMY1lvWDBIM1dWNmM0emFXdkJWZE5vMk03Nk9CK1d2b202WmdycWVH?=
 =?utf-8?B?bUtjMGFpSGFWcUtndG9tKzRvaVJPaVdNYkt3VkhWb0pjd0NSR3M3R0Z5WFNk?=
 =?utf-8?B?SWdJM0VJcEZFNG9sQUczN3BEUzRCczZIOUhjZkVETlZDQlFHenloanNweGUv?=
 =?utf-8?B?K3VvSmtuYWRxLzhDdzFQTmdqTEdObUVkdGdqVTlvdjFnSzBCenQyaVBPVnRs?=
 =?utf-8?B?bkFrU0tJZnZSWHl0WHlmQTZjdXFMekw1TjhjemxJT24vVHJzRTVkOHg3eHhJ?=
 =?utf-8?B?bUhuVHptdW5KOXA4V3F2aWlvNHdyREgwT2E0TjIvNHNLdEhibTQzRjFubTZq?=
 =?utf-8?B?ejRmeXVURzhZYkRUcExUUVpNcmxEb0Z6d2xON3FUZ3VOME1mbFU5S21JNU80?=
 =?utf-8?B?bUxKaW85VVdGaTdLVVg0aWpGdW5yNU5uZ2V6TDdOM283TE1EYzdYTDBnV3Fk?=
 =?utf-8?B?ZkxzRHlwQzM3MGNnMVhNZmNraWp6ME1VRmtrQi9RYmdJTUhiMlJnOXU3UUU2?=
 =?utf-8?B?QVY0Y3lhYTR2dSt6YUp2N09OaFM0NytnaFBYRk1mZ3I4ckhiZGI2UlFqTXJs?=
 =?utf-8?B?c3l4eEhVM2U5K3dUV0dhV0RwdUx6Vk5nanU1Y2xJc09WODhNcXUwcjcxQS9F?=
 =?utf-8?B?bTA1VnVadEFVOEsvWnJnS1FaaTdFdVdBYjF4cncrU21OdHRPbXFmZnVJazJ4?=
 =?utf-8?B?ZXFXVmd6VmxXVW5hYllERlZkWnk1T2ZBTmZaemVvd2tNTmFrdTlGaFJDNGwz?=
 =?utf-8?B?cG5LOXBWVTlRMEo3OFRUamR0ZENyY1lqWVdEUXozYit0WktFbXU0SzJjZmRx?=
 =?utf-8?B?aU5ZdGRMemVaMUVaQW52djF3cllJNXo3UTJpT2hMbjR0M2JhL244WGRUNXhO?=
 =?utf-8?B?d0sxVldybjIyRk5Ib1poV2lCelhGWjNmVWp2V3dOWUZMdmF1MFJUdUF2SUZX?=
 =?utf-8?B?UTRJTkFyLzlFOUgySTBHY3laanVsTG0vK2krbW5yLy9vekQ1VkdtenZocTJ6?=
 =?utf-8?B?UkdQRjhmMkRXWVVxSTFsNXQ0bHFIZlVvYUd6bFlpL2FON29rTWVlTWllM3lq?=
 =?utf-8?B?Y1VUUHBjbGRTRkloV0V2TmZWbFFBSThBcjNleldkdUlBVEF1QUs1cXUvL3FS?=
 =?utf-8?B?dVJ1WEhJNTFxRHY3bHVGWmpYTTQrOVNIRGJjZWtmMlFUVWVFalFlODFDK0pH?=
 =?utf-8?B?dDJkb1NwSCtWbXhCUjJ0cUhqa3VhbTN4VnRaZ3lyaGRoM0VTYmUrcGF5WUtp?=
 =?utf-8?B?RVVrU0MvVER1blJGbUR3RFVmRFJVeXpUMmZueXpqQzZiRkgzVHhiZzJIVTR0?=
 =?utf-8?B?aDFGOXI4RjhhU3V3UzB6d29ucE1wUXAyYlBHRTVlbzVlTHZoQXRvWW81T0tV?=
 =?utf-8?B?TmVnNm5MZEZNWng2dVRDYWpOWWtCbDdCTzlsdmxUa2NsZWU2VEEvODBtRy9s?=
 =?utf-8?B?N2ZxSGFvRHJ0WUgzQWRGWDN3dkV4cVR5blk2bFFxZk9mTUR3MGNRcHV0STdD?=
 =?utf-8?Q?9eRkWKMijh4kscBc=3D?=
X-Exchange-RoutingPolicyChecked: CE24iivBoN9uRL2TgG/6PS7SM1LnOLwIAqIEF9eS2g+9PdAz7iJKdbyzVf35euB9uKI35qnBQta1cvzIbbmGbyEdxmebdp2Y6CD4EpI+nAz6RVymGi4S1Vgdjj981AHembe7CnTX6EY+aPHd1vmmJ6BnyXUhvZ0qLZ+TcqvvH2SUsWaIb4jq8gkYHQdAJxPlDoywLYfYZOirUj/Uyo0RqkZo9Q7hwupSl6slW9LjTwjxU9IxJ2FtSMo2aiG4saRFONedG6USORmmX3H2WhKzPwd4/6jnq3F2OPr27yuwIv0YCHvQIGXqcocv3lAJi6/jiFFjFEQryC00Vst8qcHnqg==
X-MS-Exchange-CrossTenant-Network-Message-Id: bfea45dc-bd15-42a6-d133-08df57d76b36
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:38:04.8548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q9u08chgjdLpDyY6a89RMZ+PQuU6x/yemt2hL65q3LmiG5z1nS3sd5cMJVyFaXK+q1v9NHu318nKcN0W+MEEydTZszkuYySqPTdg2+nte/Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6319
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 at 13:19:07 +0100, Sebastian Brzezinka wrote:
> Replace  array element count with the ARRAY_SIZE() helper from
> igt_macros.h, and include that header where it was not yet included.
> 

I did grep out a few places that you didn't cover, but these are not direct
converts (they aren't just expansions of the ARRAY_SIZE() macro).

Namely:

tests/amdgpu/amd_vpe.c
271:    for (i = 0; i < sizeof(patch_vpec_index) / sizeof(uint32_t); i++) {
276:    for (i = 0; i < sizeof(patch_dst_luma) / sizeof(uint32_t); i++) {

tests/chamelium/kms_chamelium_audio.c
116:    sizeof(test_sampling_rates) / sizeof(int);
130:static int test_frequencies_count = sizeof(test_frequencies) / sizeof(int);

tests/kms_writeback.c
114:    for (i = 0; i < sizeof(fourcc) / sizeof(uint32_t); i++) {

In all of these the arrays have the same type as the denominator
sizeof()'s argument, it's just spelled out directly. I think these are
worth converting to ARRAY_SIZE() too, here or in a separate patch (since
it's not a direct replacement like the other changes here)

(for reproducibility: i used

rg "^[^#]*sizeof\(.*\).*/.*sizeof\(.*\)"

on this and manually reviewed the output, but its like 30min to midnight
when im writing this and this is not the time to be writing regex, so it
probably warrants a double check for any omitted files. main point of the
comment still stands)

Thanks
Krzysztof

> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
