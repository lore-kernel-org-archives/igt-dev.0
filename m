Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962ED606A32F
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RSz0jj1H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49F3E10FE6F;
	Tue,  8 Dec 2026 21:31:29 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012026.outbound.protection.outlook.com
 [40.93.195.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1307810FE6F
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:30:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nY2M+H9zViJNnsGfvrRcmyx6V2glYLn0EjuFH4re5oeG58Uv4lfL3pjaKr8/fD/P1vqcVjIyihrlfNk7iGDdPH4kjGeX876lSO5vCmTm//iye0891P1RMrOQ9SlxAERD+dIA51uC6r7vFuq2qDvsAfs6j2G7qMKG3C0IVvzhAcYoY/8wH18gNbrzvPnX2v6xbiA17tU6gzs/Bix/MZCMfw5JU9TxJMvz/Xqy6EOYMbFpunbC8eZeXYHCWHsAOKnzYOA5vGOinz6XlQmDeD/1zOWgCDX8iv8monwKrX73Y/92lehdzjpm6YH25BP86Q5f7byFu/VppPXcpw9WNNoijA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HmomqEaR2AGWWk/WSRsBY/UOBvRq9g0VuVkDf0d5spA=;
 b=cPbYplzoAriN8y+BXeuvG7/V+oOPV+fNQV+LYT7Nnlb3WKACvvn3uLsR4cUDrHKNSghhpPM7Cy0oO4ImAvi6qfH96njZk5RiikqS0abD89ed4hK89e5OwBKnYldfUAfCkkoHpAFmUx8jNLu0lT2O4FE1WIuu1U1ZiNRvO9KwrOVaCfrU93CEg9ZdQd1WxCmjp8SEbpzHJVJ8wBeG9Cvjme3F+9ITckLkYc9YEpLqtGUaKXBZSk73Xcx0bNjltfJOBVtGbU7zqVhOOdf6AQezLvtTi8nrEJYIMqs6ETO9cFO/uo62CCMg7S3siSWNdrgIEulRAL5dCYT9KcVEKsdI/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HmomqEaR2AGWWk/WSRsBY/UOBvRq9g0VuVkDf0d5spA=;
 b=RSz0jj1HCZzl+U+orgwjXImSZQUuIOId6nD2ffYYSP+4wsvjFMbFo/rvD2ToIXPN1Nslz1/55CqWRYtPxx0fJ8c+T8uDavahaNkfK5bx2Q7iK8WK12w2hInTsi1rx3b1ZjEaIctaBGLJAJ8Eonxq54t2ZA4Jp/JqVcCXqRXuQC8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH1PPF12253E83C.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::606) by MW4PR12MB7357.namprd12.prod.outlook.com
 (2603:10b6:303:219::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 21:30:12 +0000
Received: from CH1PPF12253E83C.namprd12.prod.outlook.com
 ([fe80::55f8:5c60:e572:145]) by CH1PPF12253E83C.namprd12.prod.outlook.com
 ([fe80::55f8:5c60:e572:145%8]) with mapi id 15.21.0662.007; Tue, 8 Dec 2026
 21:30:12 +0000
Message-ID: <b77ec444-76ec-4326-971d-f15c59e51295@amd.com>
Date: Tue, 8 Dec 2026 16:30:06 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test with
 multiple overlays
To: "Li, Yuling" <Yuling.Li@amd.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Cc: "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>
References: <20261120073049.91138-1-Yuling.Li@amd.com>
 <BY5PR12MB4228DE1EADD63B9F9F124566F6572@BY5PR12MB4228.namprd12.prod.outlook.com>
Content-Language: en-US
From: Ivan Lipski <ivan.lipski@amd.com>
Organization: AMD Inc.
In-Reply-To: <BY5PR12MB4228DE1EADD63B9F9F124566F6572@BY5PR12MB4228.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0378.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::6) To CH1PPF12253E83C.namprd12.prod.outlook.com
 (2603:10b6:61f:fc00::606)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PPF12253E83C:EE_|MW4PR12MB7357:EE_
X-MS-Office365-Filtering-Correlation-Id: 7371b5e0-609b-4d26-24b5-08df557270d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: LEGHJqNyPB8TILqZUXwlcC8d4mxEZzwGT6PvFgWzhfzLAHyRAfBMBpWIg9YZc7+N9i5m63fky9DUbrojh1/jwLE1eIYL8QQPSA+BAgl9ZGTc2hd7ceqBoN5PAOe4fGgcApfA1dz/aZNG9UiZ3bev5ogwCPn1a2OAH+SsfQlww2qxBWUekcvcZvsueSLDoQDhy2WG1gUQYLRw6Tr/YP+KpXn9AkUwyp7QJqARcjp+SvbeZ7aghRMOeqgEQlNo3//haWj+Xs9l7TZmeXPy1fzHxRIlGa8IIgtTp3J1vBH9HoCyZnHGmcBD2qxtgTvo152FrqvaPIJFsem2qHTFTkv3wkwGlqiuPvvTYe6ZRQHbHAQHjv0wISJONwqKaCPyCSEie2NhcpjUj6Jylpbz88wDdJXySVziUJ2rDvk7FpMS9ExIsVic2fupcP3nWNWBcvVY8owTONcyddYp1ylEjyfXJqwpUyjyJmTQq+chCatCUA3vjpjIarhZGzSfq5a1hks+B6SBW9PfuYMHV7wi3mslYBwx5UBGCQWK38V8Iuegp0PZ670Thl8811Np9LSmyjoP9YiOsjnhlv8mBVt4tvxRtbjiP3nsJrBOkTPM/fBhrPXY+Eno/hPdUfHpUKlr/t3z74CZI3qM22UaG4QIzU/mp6SJ8RoRotfLE9aimAMyskA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH1PPF12253E83C.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STVENWxrSlY3ejNHc1VjRmZ2cjVXSUF4NVd0K3hXOUtCbHp4R0FMUnR3TmNy?=
 =?utf-8?B?Uy82MVpnOGdDOVd0TU5CSURFRktMWEhZWkFDeGowU1hHcnFGRnIzTWM0Y25q?=
 =?utf-8?B?UUpRQU5ZUjRNZ0M1eXBsNkp3dnVmaTgzeE1HV3BlZHZROEtsMWJpVUJhSUt0?=
 =?utf-8?B?UHl3b1hXYk5hTWFsRnZvamRVb3hDOVZXUll6b3VjMVNBOWl5d05iK0x6K2Nn?=
 =?utf-8?B?b2JLS1VwSmxSclNaVmhCajJtMHZYeUFVeG5Hd1ZySk1iKzZEVEtTSndUMndy?=
 =?utf-8?B?Nlg1N0hhQkFZZVQ1RnhFcnR3M2JGSUhkMElBcDZvVk1GTmd4N2FtNzBXTUpq?=
 =?utf-8?B?clZKZml5NEE1bmtPZHJ5QXB4MVQ3WjVoMnBBeGgvZGZMZ2ZSRkhDRHY0TThT?=
 =?utf-8?B?aGhMMkpnZTZtSWNyaVM1OVlMR3hObGpSVmRORzVVSjlVZlZkTERQczBDck1G?=
 =?utf-8?B?cmlRanpnWFV5bi9JcGdFSENYb3ZDV1g3aDFUWW9Bb1gzTzU4SDZGMzgxLzJY?=
 =?utf-8?B?L2V6L0dqKzA0cTZkVW5xODNZMmZHdUpJL3RVcktBcEp2UnA5bGdvc2hXTVFO?=
 =?utf-8?B?L1AxUk5KM2JISk14cDJSd2IrcHpWSTEweE55WUhiU0VUUGYzRE9SRU43akVN?=
 =?utf-8?B?aDVDWG9PYXBPZ0IwTUs1T2dzdklXQ0prY3RQL2xJSWxwbEwrbU5SdGJhMG55?=
 =?utf-8?B?S1ZOKzBDUDQweFN1WlpOd2lrODVaZGl0cktHNVZSc3NVQzI3MmtudjFzT3Qz?=
 =?utf-8?B?eUplMEYwTlE3c2JCRHViR3NvVjVlb0l0MGNnTXZ0N1RDaWw4TzBVRmlxaWF0?=
 =?utf-8?B?dGtxVmMybDJ1QVVpN0xQeDdicytPUTl1V0hWaVIrbS9UM2h2ZVJYZmZ4WnBE?=
 =?utf-8?B?cG1UQmpIR0RQRm9Jc2wvZFpxMjZvRCttblBYVHQzMjl3VDJuWlBCZ3VQTm9a?=
 =?utf-8?B?Z1UrMGtSNWpPNG1WUURGWE92VXgyN0tnR1dwSm44ZE1XMUt0Z2Q2SGNaYzhB?=
 =?utf-8?B?NGdNam9KR1UxYUVPZkVNWlJ4L0dybXN3Q25XVy9GK3hNU3RFSG1ZcUlFMXNK?=
 =?utf-8?B?dnd3TmVpYmM3RXhrUGtWMWVzVU91VWNuQ0lGNjJDRWIvbVZXclVFYW5IY0kw?=
 =?utf-8?B?L25VUHhIVS9FaDY2SkcwekV4M05qUlJjR3A5dytOZjJwQ3ZlRFBaeUMrcUlG?=
 =?utf-8?B?OEljVnFVR2k3UWh4MExBdmNnWitUZzN4ZGN5bnRJcWpYcGd6TFRoSmNrVnZ6?=
 =?utf-8?B?U09jUGxKSThRdWs0TXV1ci9IaGc3K2NXTndXTTFtT0F2T1NmdEFTaTJMREk0?=
 =?utf-8?B?cnpGZFlPUER0Z0NmRGt3Sk94SFhHRjIxQ3c3dEIxVEdUbEJTbnd2U0U2Wnox?=
 =?utf-8?B?bnkzVDRjdmhyQS8vZ29EeERocUZXSUF2dXRteXVsRllsZ0dUVWNITTFJdHg2?=
 =?utf-8?B?S2x2ZU01eVAzVUMxOW04UitnQk40QVJXWkovSTBjMHFHVUhRTy9nOTFOaWEx?=
 =?utf-8?B?bGJweFF2Z0Fyc3R4QVZpaEZOTHlSRER5Uk4vM2hWNkVLdnNZNG8xSWllKzNs?=
 =?utf-8?B?eFBWOUNKeExHTTd0ZEEzQVZLQjVGRWFlSmRDSVZpNW9ka094Z3I1TUNsNE8z?=
 =?utf-8?B?czhZQWdHRTY2S3A4VnI2Ym43Z2crOVU5eFluNHZ2QzVXNTUvN3NWSWlEc1Iv?=
 =?utf-8?B?WXduQmoybFhFd003VUIzTitydnFKOFIwc1JtQ2NPZG92Q2phYzJ2Z2hiZ1RS?=
 =?utf-8?B?cUYrWXJ1cHFBWXdyQjdBSVdodTYrb2NiWjdyM3ZJWW1rd2lsbXQzTjhPdHdm?=
 =?utf-8?B?cUNHQkcvbXNya3hOaENjSUtITVJtRG5wWlV3cUx3dGpaWW9ET1AvUS91LzQ0?=
 =?utf-8?B?Z212cEpSNUx0STZDVUd4RVF2S1kySkgvcWN2K2pSRUhlYmo4dmhja2ZNeEkr?=
 =?utf-8?B?R0Z4VVJmREpDTGZqb3NaOWNtNGZHa2ZPTGErenh4MUV2QjhQN1NCQklMSm9X?=
 =?utf-8?B?RklKY1p2cmU0TzUxT0xLVWxheW9CckdVT3liMXZpZ1JYUndnVW1ZNERTV292?=
 =?utf-8?B?SUF4clgvRzFib3hxLzNOd1dsN2FRbkhkN0krc1JnWThBTndyNGJEdVJjclR0?=
 =?utf-8?B?OHF0WXlLa0pZVjRiRTExRGNRVGM1OHo4bVhMZDF3TnhueUtkbDM2Z2FITTMw?=
 =?utf-8?B?VUU5dUFMdUhjcklHNnovVDIxSTd3WW96c2lTSHhpVW9ORnM0Q2U5bWZIUzBH?=
 =?utf-8?B?VGtqeU9SR2VpazhaYmc0M3VrNW9rTEpuby9PYjFzbHZCWFhra2pnbTBCOFVB?=
 =?utf-8?B?aXFWNGgxNjhuSGtqbDBMWityN0w4OWt0Z3NuS3NRQkRrZkV0YnRWdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7371b5e0-609b-4d26-24b5-08df557270d4
X-MS-Exchange-CrossTenant-AuthSource: CH1PPF12253E83C.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 21:30:11.9406 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HkaXDgQv34/TlcR7uHvW2R3td5Bd1wjMcn23odeQfYIf1RWBRZTdxeOkZJhVzeILGN76o9ZR4iKZRjnOXCZKnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7357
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 04:13, Li, Yuling wrote:

Hey Yuling,

I think it would make more sense to add this testcase to
amd_cursor_overlay IGT test.

Maybe similar to amd_cursor_overlay@max-planes, but without testing 
OVERLAY cursor (ie no switching to YUV format to trigger Overlay cursor)

What do you think?

> AMD General
> 
> +Cc: @LIPSKI, IVAN <mailto:IVAN.LIPSKI@amd.com>
> 
> Hi Ivan,
> 
> Could you please review the AMD display / multi-overlay cursor coverage 
> in this patch?
> 
> Best regards,
> Yuling
> 
> ------------------------------------------------------------------------
> *From:* Li, Yuling <Yuling.Li@amd.com>
> *Sent:* Friday, November 20, 2026 3:30 PM
> *To:* igt-dev@lists.freedesktop.org <igt-dev@lists.freedesktop.org>
> *Cc:* Prosyak, Vitaly <Vitaly.Prosyak@amd.com>; Li, Yuling 
> <Yuling.Li@amd.com>
> *Subject:* [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test 
> with multiple overlays
> 
> Exercise native cursor visibility while three overlay planes are
> switched between quadrant positions.
> 
> This reproduces incorrect cursor suppression when a split overlay
> is mistaken for a split partner that covers the lower pipe.
> The issue exposed by this test was fixed in Linux kernel.
> 
> Signed-off-by: Yuling Li <Yuling.Li@amd.com>
> ---
>   tests/kms_plane_cursor.c | 233 ++++++++++++++++++++++++++++++++++++++-
>   1 file changed, 228 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/kms_plane_cursor.c b/tests/kms_plane_cursor.c
> index 4b69f1a17..48e5a1c13 100644
> --- a/tests/kms_plane_cursor.c
> +++ b/tests/kms_plane_cursor.c
> @@ -24,7 +24,7 @@
>    * TEST: kms plane cursor
>    * Category: Display
>    * Description: Tests cursor interactions with primary and overlay planes.
> - * Driver requirement: i915, xe
> + * Driver requirement: i915, xe, amdgpu
>    * Mega feature: General Display Features
>    */
> 
> @@ -37,6 +37,10 @@
>    * SUBTEST: primary
>    * Description: Tests atomic cursor positioning on primary plane
>    *
> + * SUBTEST: multi-overlay
> + * Description: Tests native cursor positioning with three overlays 
> arranged in
> + *              quadrants while switching their positions
> + *
>    * SUBTEST: viewport
>    * Description: Tests atomic cursor positioning on primary plane and 
> overlay plane
>    *              with buffer larger than viewport used for display
> @@ -47,13 +51,14 @@
>    *
>    * Some assumptions made:
>    * - Cursor planes can be placed on top of overlay planes
> - * - DRM index indicates z-ordering, higher index = higher z-order
> + * - Overlay z-order follows zpos, with plane ID used to break ties
>    */
> 
>   enum {
>           TEST_PRIMARY = 0,
>           TEST_OVERLAY = 1 << 0,
>           TEST_VIEWPORT = 1 << 1,
> +       TEST_MPO = 1 << 2,
>   };
> 
>   typedef struct {
> @@ -73,6 +78,7 @@ typedef struct data {
>           igt_display_t display;
>           igt_plane_t *primary;
>           igt_plane_t *overlay;
> +       igt_plane_t *overlays[3];
>           igt_plane_t *cursor;
>           igt_output_t *output;
>           igt_crtc_t *crtc;
> @@ -81,6 +87,7 @@ typedef struct data {
>           igt_fb_t ref_fb;
>           igt_fb_t pfb;
>           igt_fb_t ofb;
> +       igt_fb_t mpo_fbs[3];
>           igt_fb_t cfb;
>           int drm_fd;
>           rect_t rect;
> @@ -88,6 +95,49 @@ typedef struct data {
>           uint64_t max_curh;
>   } data_t;
> 
> +enum quadrant {
> +       TOP_LEFT,
> +       TOP_RIGHT,
> +       BOTTOM_LEFT,
> +       BOTTOM_RIGHT,
> +       QUADRANT_COUNT,
> +};
> +
> +static const enum quadrant mpo_slots[3][3] = {
> +       { TOP_RIGHT, BOTTOM_RIGHT, BOTTOM_LEFT },
> +       { BOTTOM_RIGHT, BOTTOM_LEFT, TOP_RIGHT },
> +       { BOTTOM_LEFT, TOP_RIGHT, BOTTOM_RIGHT },
> +};
> +
> +static const double mpo_colors[3][3] = {
> +       { 0.25, 0.25, 0.25 },
> +       { 0.50, 0.50, 0.50 },
> +       { 0.75, 0.75, 0.75 },
> +};
> +
> +static int plane_zpos_cmp(const void *left, const void *right)
> +{
> +       igt_plane_t *plane_left = *(igt_plane_t * const *)left;
> +       igt_plane_t *plane_right = *(igt_plane_t * const *)right;
> +       uint64_t zpos_left = 0, zpos_right = 0;
> +
> +       if (igt_plane_has_prop(plane_left, IGT_PLANE_ZPOS) &&
> +           igt_plane_has_prop(plane_right, IGT_PLANE_ZPOS)) {
> +               zpos_left = igt_plane_get_prop(plane_left, IGT_PLANE_ZPOS);
> +               zpos_right = igt_plane_get_prop(plane_right, 
> IGT_PLANE_ZPOS);
> +       }
> +
> +       if (zpos_left < zpos_right)
> +               return -1;
> +       if (zpos_left > zpos_right)
> +               return 1;
> +       if (plane_left->drm_plane->plane_id < plane_right->drm_plane- 
>  >plane_id)
> +               return -1;
> +       if (plane_left->drm_plane->plane_id > plane_right->drm_plane- 
>  >plane_id)
> +               return 1;
> +       return 0;
> +}
> +
>   /* Common test setup. */
>   static void test_init(data_t *data, igt_crtc_t *crtc, igt_output_t 
> *output,
>                         unsigned int flags)
> @@ -99,9 +149,20 @@ static void test_init(data_t *data, igt_crtc_t 
> *crtc, igt_output_t *output,
> 
>           data->primary = igt_crtc_get_plane_type(data->crtc,
>                                                   DRM_PLANE_TYPE_PRIMARY);
> -       if (flags & TEST_OVERLAY)
> +       data->overlay = NULL;
> +       memset(data->overlays, 0, sizeof(data->overlays));
> +       if (flags & TEST_MPO) {
> +               for (int i = 0; i < ARRAY_SIZE(data->overlays); i++)
> +                       data->overlays[i] =
> +                               igt_crtc_get_plane_type_index(data->crtc,
> +                                                             
> DRM_PLANE_TYPE_OVERLAY,
> +                                                             i);
> +               qsort(data->overlays, ARRAY_SIZE(data->overlays),
> +                     sizeof(data->overlays[0]), plane_zpos_cmp);
> +       } else if (flags & TEST_OVERLAY) {
>                   data->overlay = igt_crtc_get_plane_type(data->crtc,
>                                                           
> DRM_PLANE_TYPE_OVERLAY);
> +       }
>           data->cursor = igt_crtc_get_plane_type(data->crtc,
>                                                  DRM_PLANE_TYPE_CURSOR);
> 
> @@ -127,10 +188,40 @@ static void test_fini(data_t *data)
>           igt_plane_set_fb(data->primary, NULL);
>           if (data->overlay)
>                   igt_plane_set_fb(data->overlay, NULL);
> +       for (int i = 0; i < ARRAY_SIZE(data->overlays); i++)
> +               if (data->overlays[i])
> +                       igt_plane_set_fb(data->overlays[i], NULL);
>           igt_plane_set_fb(data->cursor, NULL);
>           igt_display_commit2(&data->display, COMMIT_ATOMIC);
>   }
> 
> +static rect_t quadrant_rect(const data_t *data, enum quadrant quadrant)
> +{
> +       int split_x = (data->mode->hdisplay + 1) / 2;
> +       int split_y = (data->mode->vdisplay + 1) / 2;
> +       rect_t rect = {
> +               .x = quadrant == TOP_RIGHT || quadrant == BOTTOM_RIGHT ?
> +                    split_x : 0,
> +               .y = quadrant == BOTTOM_LEFT || quadrant == BOTTOM_RIGHT ?
> +                    split_y : 0,
> +       };
> +
> +       rect.w = rect.x ? data->mode->hdisplay - split_x : split_x;
> +       rect.h = rect.y ? data->mode->vdisplay - split_y : split_y;
> +       return rect;
> +}
> +
> +static pos_t quadrant_cursor_pos(const data_t *data, int size,
> +                                enum quadrant quadrant)
> +{
> +       rect_t rect = quadrant_rect(data, quadrant);
> +
> +       return (pos_t) {
> +               .x = rect.x + (rect.w - size) / 2,
> +               .y = rect.y + (rect.h - size) / 2,
> +       };
> +}
> +
>   /*
>    * Draws white and gray (if overlay FB is given) on the primary FB.
>    * Draws a magenta square where the cursor should be over top both planes.
> @@ -239,10 +330,117 @@ static void test_cursor_spots(data_t *data, int 
> size, unsigned int flags)
>           }
>   }
> 
> +static void set_mpo_overlays(data_t *data, int phase)
> +{
> +       for (int i = 0; i < ARRAY_SIZE(data->overlays); i++) {
> +               rect_t rect = quadrant_rect(data, mpo_slots[phase][i]);
> +
> +               igt_plane_set_fb(data->overlays[i], &data->mpo_fbs[i]);
> +               igt_plane_set_position(data->overlays[i], rect.x, rect.y);
> +               igt_plane_set_size(data->overlays[i], rect.w, rect.h);
> +               igt_fb_set_position(&data->mpo_fbs[i], data- 
>  >overlays[i], 0, 0);
> +               igt_fb_set_size(&data->mpo_fbs[i], data->overlays[i],
> +                               rect.w, rect.h);
> +       }
> +}
> +
> +static void disable_mpo_planes(data_t *data)
> +{
> +       for (int i = 0; i < ARRAY_SIZE(data->overlays); i++)
> +               igt_plane_set_fb(data->overlays[i], NULL);
> +       igt_plane_set_fb(data->cursor, NULL);
> +}
> +
> +static void draw_mpo_reference(data_t *data, int phase, pos_t cursor_pos,
> +                              int cursor_size)
> +{
> +       cairo_t *cr = igt_get_cairo_ctx(data->drm_fd, &data->ref_fb);
> +
> +       igt_paint_color(cr, 0, 0, data->ref_fb.width, data->ref_fb.height,
> +                       1.0, 1.0, 1.0);
> +
> +       for (int i = 0; i < ARRAY_SIZE(data->overlays); i++) {
> +               rect_t rect = quadrant_rect(data, mpo_slots[phase][i]);
> +
> +               igt_paint_color(cr, rect.x, rect.y, rect.w, rect.h,
> +                               mpo_colors[i][0], mpo_colors[i][1],
> +                               mpo_colors[i][2]);
> +       }
> +
> +       igt_paint_color(cr, cursor_pos.x, cursor_pos.y,
> +                       cursor_size, cursor_size, 1.0, 0.0, 1.0);
> +       igt_put_cairo_ctx(cr);
> +}
> +
> +static void test_cursor_mpo(data_t *data, int size)
> +{
> +       igt_crc_t references[3][QUADRANT_COUNT];
> +       igt_crc_t test_crc;
> +       const enum quadrant positions[] = {
> +               BOTTOM_RIGHT,
> +               TOP_LEFT,
> +               TOP_RIGHT,
> +               BOTTOM_LEFT,
> +       };
> +
> +       igt_pipe_crc_start(data->pipe_crc);
> +
> +       /*
> +        * Capture every software-composited reference before enabling the
> +        * overlays. This leaves the hardware pass free to switch overlay
> +        * topology while the native cursor remains enabled.
> +        */
> +       for (int phase = 0; phase < ARRAY_SIZE(mpo_slots); phase++) {
> +               for (int i = 0; i < ARRAY_SIZE(positions); i++) {
> +                       pos_t cursor_pos =
> +                               quadrant_cursor_pos(data, size, 
> positions[i]);
> +
> +                       draw_mpo_reference(data, phase, cursor_pos, size);
> +                       igt_plane_set_fb(data->primary, &data->ref_fb);
> +                       disable_mpo_planes(data);
> +                       igt_display_commit_atomic(&data->display, 0, NULL);
> +                       igt_pipe_crc_get_current(data->drm_fd, data- 
>  >pipe_crc,
> +                                                &references[phase][i]);
> +               }
> +       }
> +
> +       igt_plane_set_fb(data->primary, &data->pfb);
> +
> +       for (int phase = 0; phase < ARRAY_SIZE(mpo_slots); phase++) {
> +               set_mpo_overlays(data, phase);
> +
> +               for (int i = 0; i < ARRAY_SIZE(positions); i++) {
> +                       pos_t cursor_pos =
> +                               quadrant_cursor_pos(data, size, 
> positions[i]);
> +
> +                       /*
> +                        * The first commit for each phase switches overlay
> +                        * positions with the cursor on the bottom-right 
> pipe.
> +                        * Subsequent commits only move the cursor.
> +                        */
> +                       igt_plane_set_fb(data->cursor, &data->cfb);
> +                       igt_plane_set_position(data->cursor,
> +                                              cursor_pos.x, cursor_pos.y);
> +                       igt_display_commit_atomic(&data->display, 0, NULL);
> +
> +                       if (is_amdgpu_device(data->drm_fd))
> +                               igt_wait_for_vblank_count(data->crtc, 1);
> +
> +                       igt_pipe_crc_get_current(data->drm_fd, data- 
>  >pipe_crc,
> +                                                &test_crc);
> +                       igt_assert_crc_equal(&references[phase][i], 
> &test_crc);
> +               }
> +       }
> +
> +       igt_pipe_crc_stop(data->pipe_crc);
> +}
> +
>   static void test_cleanup(data_t *data)
>   {
>           igt_remove_fb(data->drm_fd, &data->cfb);
>           igt_remove_fb(data->drm_fd, &data->ofb);
> +       for (int i = 0; i < ARRAY_SIZE(data->mpo_fbs); i++)
> +               igt_remove_fb(data->drm_fd, &data->mpo_fbs[i]);
>           igt_remove_fb(data->drm_fd, &data->pfb);
>           igt_remove_fb(data->drm_fd, &data->ref_fb);
>   }
> @@ -257,6 +455,9 @@ static void test_cursor(data_t *data, int size, 
> unsigned int flags)
>           sw = data->mode->hdisplay;
>           sh = data->mode->vdisplay;
> 
> +       igt_skip_on((flags & TEST_MPO) &&
> +                   (size > sw / 2 || size > sh / 2));
> +
>           test_cleanup(data);
> 
>           igt_create_fb(data->drm_fd, sw, sh, DRM_FORMAT_XRGB8888,
> @@ -265,7 +466,19 @@ static void test_cursor(data_t *data, int size, 
> unsigned int flags)
>           igt_create_color_fb(data->drm_fd, sw, sh, DRM_FORMAT_XRGB8888,
>                               DRM_FORMAT_MOD_LINEAR, 1.0, 1.0, 1.0, 
> &data->pfb);
> 
> -       if (flags & TEST_OVERLAY) {
> +       if (flags & TEST_MPO) {
> +               int width = (sw + 1) / 2;
> +               int height = (sh + 1) / 2;
> +
> +               for (int i = 0; i < ARRAY_SIZE(data->mpo_fbs); i++)
> +                       igt_create_color_fb(data->drm_fd, width, height,
> +                                           DRM_FORMAT_XRGB8888,
> +                                           DRM_FORMAT_MOD_LINEAR,
> +                                           mpo_colors[i][0],
> +                                           mpo_colors[i][1],
> +                                           mpo_colors[i][2],
> +                                           &data->mpo_fbs[i]);
> +       } else if (flags & TEST_OVERLAY) {
>                   int width = (flags & TEST_VIEWPORT) ? data->rect.w + 
> pad : data->rect.w;
>                   int height = (flags & TEST_VIEWPORT) ? data->rect.h + 
> pad : data->rect.h;
> 
> @@ -281,7 +494,10 @@ static void test_cursor(data_t *data, int size, 
> unsigned int flags)
>                               data->crtc);
>           igt_display_commit2(&data->display, COMMIT_ATOMIC);
> 
> -       test_cursor_spots(data, size, flags);
> +       if (flags & TEST_MPO)
> +               test_cursor_mpo(data, size);
> +       else
> +               test_cursor_spots(data, size, flags);
>   }
> 
>   int igt_main()
> @@ -304,6 +520,9 @@ int igt_main()
>                   { "viewport", TEST_PRIMARY | TEST_OVERLAY | TEST_VIEWPORT,
>                     "Tests atomic cursor positioning on primary plane 
> and overlay plane "
>                     "with buffer larger than viewport used for display" },
> +               { "multi-overlay", TEST_PRIMARY | TEST_MPO,
> +                 "Tests native cursor positioning while switching three 
> overlay "
> +                 "planes between quadrant positions" },
>           };
> 
>           igt_fixture() {
> @@ -334,6 +553,10 @@ int igt_main()
>                                                                
> DRM_PLANE_TYPE_OVERLAY))
>                                           continue;
> 
> +                               if ((tests[i].flags & TEST_MPO) &&
> +                                   igt_crtc_count_plane_type(crtc, 
> DRM_PLANE_TYPE_OVERLAY) < 3)
> +                                       continue;
> +
>                                   igt_display_reset(display);
> 
>                                   igt_output_set_crtc(output,
> --
> 2.34.1
> 

-- 
Thanks,
Ivan Lipski

