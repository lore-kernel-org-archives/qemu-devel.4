Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C683606A683
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=mmOLWPhv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiEKR-0001mi-AV; Mon, 28 Dec 2026 12:16:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xiEKQ-0001mU-9G; Mon, 28 Dec 2026 12:16:10 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xiEKO-0005Q9-2y; Mon, 28 Dec 2026 12:16:09 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/Tnjy0oXEc5RudjUtH/mEpUi+I5ODGTS4QK2KF08nO1RAWl02ywhFzmJWFEl/ONoIZL4zzp25zwgWVpGcjW//yvcKlnjBkDAWHWXrirAGHl13UbhlZveyLfCvM4B7aZyn1f8qev5Kmdw/bXqBrlmHOs1xH/m3I4HD/MScDl8HhSMYH6ei0CXTwmrFJDOGz6IzxoCRKU16qu/wUAs2qKd8lUG4cexuZhUCsVoqW8/UkcPzhmicyfPvNfKbZZ079dMZ+yy8oOtA5dd7C9UXRVtp4soIuAhy1QYQjEVP6XtBQj45ozOFTO5tz+KS62j2SZgQ8UmdZC21qA3zRs6OXWbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DDjVzrFwARxX7MP41XVhWrm9a5Ma4YH1cUJ/VrNnwNA=;
 b=IbWiPgNWLbBgWAxpXmCuAC0KR+H0HqFsDBjm+UNgVPjLCwEBV26n/G21FwN5dD/S9Oz4B0FZJRUvYSLgRfigrX9Z7fvOKhTNKl1bQzQ9XdLj0ugO3ojhhhU+B6DUiz9aF7hoRXbjtMK3lQayubK4QfUtYkUe4dxwqEu+P4qkn3XPrlmdmOcytnXXa9GT6nWMhB0hlOBeks7gWSleYHNXZQ5+kJ+2WuJnseFqVAHB0xJSi+2KRtJHn2Z0hcxkPzjYb0PbeOZvxNKJyiatwkB2AQ7CL533Aw/k1dsR3B/MrH1AwZpt39ASRfLqlMpBsaBpivGeaRcXVECalKObSW08Wg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DDjVzrFwARxX7MP41XVhWrm9a5Ma4YH1cUJ/VrNnwNA=;
 b=mmOLWPhv63qR8E52LO97bF1uwNTuDHSgSMjXV4IWtAFHFsLhIn6nscNVIt7pGD+Ls3Tu0IsC1nXW3P9HrrWxldtOHkPA4jnKzmz8E3UZf8gCTTq5CNBW71zkeaP2n1KbvLMj53Jmxgzn3Wa6oC//kYDeXEpPDpFWOVYkrWAAjNQEmj7N7F0qP+oUg394dxPQl9dlvdZ+K/1t33twCSN4HkD7KizCWNwgIZ3+N0fhjP14GU+73WMm8SnfT5Qt8BrPwEdgrI9WXKbVVby9EQnx5Z27OJ5tF8DbZ2y3zHGih826IY9pG0hAq9qxxZIM1aEHrzeFj4Bnm2jFSZumWn8Hbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by AS2PR08MB8574.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 28 Dec 2026 17:16:02 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:16:02 +0000
Message-ID: <fde3a201-3f8a-47c3-88a5-745ab2577b83@virtuozzo.com>
Date: Mon, 28 Dec 2026 18:16:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/qtest/dump: handle builds without CONFIG_WINDUMP
To: Rohitashv Kumar <rohit.kuma1313@gmail.com>, qemu-devel@nongnu.org
Cc: den@openvz.org, Rohitashv Kumar <roohiit@amazon.de>,
 qemu-stable@nongnu.org, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261228164316.23614-1-roohiit@amazon.de>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261228164316.23614-1-roohiit@amazon.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI5PEPF00000921.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::93b) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|AS2PR08MB8574:EE_
X-MS-PublicTrafficType: Email
client-request-id: c208ede0-af21-49b8-859d-71d056b7a419
request-id: efcdf2f2-4fbe-41ca-4e31-08df65063ff0
X-MS-Office365-Filtering-Correlation-Id: efcdf2f2-4fbe-41ca-4e31-08df65063ff0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|7416014|1800799024|10070799003|6133799003|56012099006|3023799007|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261009223027099003|261021133027099003|261022113327099003|261022075727099003|261022115727099003|261022105027099003|261021135927099003|261021123027099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: IdRnfgp3nFvOWqxLr418JAKDPAQ+KWMK8uSdQoXFIBL7EWuh4jTUYWrvo/589qjEIWRjlksrTFe3oR82o1gFiCkuc+yijDNAAHDYbbOlSxbxqMlTzfb1HBeDdDJ1LG1hxWB3EaLGLr72xD8cgCbfjOoEwty6g3YscmQUcsGx2JqesmeIOXU+U/Z1MjLlucPZJkoecMAeJM9scgn3CZ2qC/t5Bda0GJwk3xby82dxoDGQx9R6KUJlygunNFnlq5ladu232VbOrIXDjnRqEJG1GIB+UR0HTIqtyowqa4bHr4P9OR3H40gQ5wyPoXwkDI/xZmpXDMa7CzMlPDa1PWZFon9f1Pupgr1VFJ67+Ax2kMEM447YxKu4kpJFjjGCluTRh+XxrSIgT/wvNaUJ1C3oOBDFPzPeyLhXFBJYsCt5V8Vdm1/Tf/6vgvueuvT8YQN7iMizWTQhYD2uWqinuvcwDlAH1uJD6+TlZacTqa2u2WAy22ZN2wjcbFUdnCpRBOP4HcYvGdmSeFjBYGGn+ohdkq54DvZE2au4W5zrhvP00gXGkz0sse1bNRicFVEul0N5zv+f6Br/3UAOmqi2FOvaLVIDW5hWomlJgJKDxd+urfFNVc8mHycvXKfT8BXkk/05b2ytjoYnNgXy0NiHtjRuu9AsCGSBo/J3Egk1RS3f/3g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(6133799003)(56012099006)(3023799007)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261009223027099003)(261021133027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021130227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXZ1bC9vQ0ozd29saDkyNTF5Ujc5Ky96MTQ4NEpEd2hCSVpyZitqSUQyMkY0?=
 =?utf-8?B?ZlhyczNJa3FKWWYrd0c3Y0N5eGpRbmtqRnZjQjI3bVMwaEZ5L0xrTkU2cnd5?=
 =?utf-8?B?R21nRG5zZkN3Mng5TGVCdHd1Ym9abHVRbzd3K0orSVBMS0JKbFltektuTkFN?=
 =?utf-8?B?V0gydGxicGNKcFdwWndCSGFEMkJJaGdkbW5vOFpyWEtlTmRUZTAwM1JiamJq?=
 =?utf-8?B?S1kvblFjYytjMFdEUnZkVlllaTZaOFlRcmZUdkNkZ3laeldQN3NpQlErS0Zy?=
 =?utf-8?B?aHpiYTk5cDlYWkl0OXJ2OCtubWMxMU9WeUdPZHVSdUhuUDJCa3p4a2JYdnph?=
 =?utf-8?B?TkNoaEFwUVNncFp1UXpOT05qcWFRNzdCaER6Wmt6azdFcytUOVlNc1Rydk5P?=
 =?utf-8?B?OWR0bUh6UUUzV2w5TkduM3VnZW9XK0E1UVRtdzVxZEJyS2pnd0Y1ZmNkT3pX?=
 =?utf-8?B?bkdHWnE2VVZnYmFWRzEzU2JJVE95MkxrY0pLSVFPbGVXZmV0RWU2bjAyckVU?=
 =?utf-8?B?c1g0NUthQXdhNmFuSkpycmg1Qld4QWJVK1hNYUorM0NzRHlwckpZU0JKOTd5?=
 =?utf-8?B?Tk1LWUlDN0l4SHBEek83a3QvSzEvaVl0cGdSVE1YV2NEM3I3cldSWDFCQ3Vl?=
 =?utf-8?B?TTVFM1ZSbzgvNUtsWmZSSjZtTEJ4ZXh2ek1hQ2tsQXU3YUdZaGwrQ09xWHM0?=
 =?utf-8?B?Y3ZUcGF4Yi8wZXQ1MWRBTm1yWXVOd2QwSHFjcjJOb1M2SGh1aVEzT0EwSXhY?=
 =?utf-8?B?bHZabjMwT1ZFdXhjb2o0MjJoZzJtRHkwVytkNXhiUHBMTEFOOUpQTjJSK2FK?=
 =?utf-8?B?RTZYR3JkSUtPRkMxVFB3Z0dVVWJ3ZFlFSk9UdTNKRkF5eU52dnByMW0wL0RC?=
 =?utf-8?B?K1loZzVvVU8yRU1FTHNNYnFsakJWWDRQbDR0dXBCVXB5Rk5DSUs1YWRQajl5?=
 =?utf-8?B?c0k1SlNLUEZCVS91TmhpSndCbVZOU1ZNK294ZXFRV1FBUXlzMjhrR0JUMjM2?=
 =?utf-8?B?MnVZbVBZMW90RXFRd0Q3SmwzV0d4RHByTnZ5UTlXdXMyZFpmUVlpOVVKOFBF?=
 =?utf-8?B?ZUNCSVFNRWErQWJZUGx3dG5WbGZJQ0UxaFFBbkoxbitCS0dqdUlqQ3h3cmw2?=
 =?utf-8?B?U3RGZ0UvMXYraDZ4OUZSR2ROcEdPWXBaT3Fxd2pVcDdNbXYzby9uRVYxV2Zh?=
 =?utf-8?B?ZGFQY3dPMEY0VHdtd044K2RibGt0YW1XWTQyVSt6Z0dmelc5cy9oK3A4NWxy?=
 =?utf-8?B?bXhubVNnU3krOHpZSVB5UnpQRDgwSXZjSHhLNjFQdkRPT1R1NWkrT01yZGpY?=
 =?utf-8?B?M3dNeXBNalFiZnNORmxlNW90ZkRBQm0xQkJhZTZxUjJ2blk4TGJHSlhJTnpO?=
 =?utf-8?B?RjNhV0VOTzYvdDNORFBNVVhiNEFsTmxvTEZaekQ4bTFuaDVSQnBvQXI3SWVz?=
 =?utf-8?B?M3hoNFJsaWJpYmpsdWxvTXNCQWV5NFUvbzlYbVhqYXBldEg5SWJuT0VXcUNW?=
 =?utf-8?B?Q0RrTDArY0FZQzZ6QjF0WjN6UXF5RWF0UU5ZOVVBbWU2VG1RNHZTNHAwY3dr?=
 =?utf-8?B?S0swNG9SRFdQV3JOYzVxM2c4dUJ1dzNIVDA5bExuUHZYZzM3QVZCbWZLV2J1?=
 =?utf-8?B?MkFZaVJiWGREb3ozczZ5MndXNEI5RDNIaWdqSWppQk9jUXIzMVpEZ2FmYVpV?=
 =?utf-8?B?Kytwa202am9qY1FmVHVWVUZNWUpVMFZyQW9Ob3ZaMmMyRXlyMG9JV3ZHUFQ4?=
 =?utf-8?B?d3MvQUFkS1p4ZERhY1FXVi8xSmJSeGhHM3dPbUR5RGY5ZC9mKzBING93Y1dG?=
 =?utf-8?B?L2gyQnRYY3g1UDFLWFBCeWZhVU5wcWdtV2pKT3JVeGtHL21td0w4YzJ2MU1l?=
 =?utf-8?B?Z2ZlZ09NSnhuUU4zaVE0YjlKYlFGOTd4OW5RYldTak9mSFMxcVpON2FjenFX?=
 =?utf-8?B?MjVJWlZUOFJjR3ZiR3VjRVA0bjBFcXBJRUpPT3VwUEpkc05pTmQ5WGhzbDhL?=
 =?utf-8?B?OG9YYXlRWjVMMzNzdDhTR2g3T2c5djk2YVpXUkFHS0trYjlrVGNaUC9PdGcz?=
 =?utf-8?B?cjYvWG1tVXZzbzBVYWI2dDk5L1BVaE42emVhbVNUblMzNEk3UWYxelo4N2NV?=
 =?utf-8?B?dGZDR0RvOVlWUXp4cnVBOUljRzdkeUtKT2JNK29EQXdCL09FN0VMVm9aREE2?=
 =?utf-8?B?S21VS3ZCT0VRZnZscEJjLytqZ2xOaWQrMTJ6UmhnSzhyL0pKVnAvZXJDY0lu?=
 =?utf-8?B?Mm51dlAwVUlaaWh0eEdlSldwVGdoUWlaS0pFY1BEbFRlUFlybGNaY2JKSXZV?=
 =?utf-8?B?SUxCc2h2S2Y3WHpRUUFoZXY3TUJOdzhiUmIrczd5UVdiOFFBQ29Hc3BrdXc3?=
 =?utf-8?Q?MT7IiooU/EWx249Ixs5ROYGgRFWDvEH0efFK56A68ZkfP?=
X-MS-Exchange-AntiSpam-MessageData-1: Wv4HzmoYNpbITg==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efcdf2f2-4fbe-41ca-4e31-08df65063ff0
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:16:02.7944 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fywsNWbltuI1rR0MlKhipzXEbl7PzcxzpDYGB4fSy38Q5885qEeNP8fLW4BVYjSOKjohIm2DnK7aK8MOJEE69A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB8574
Received-SPF: pass client-ip=2a01:111:f403:c207::3;
 envelope-from=den@virtuozzo.com;
 helo=MRWPR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 17:43, Rohitashv Kumar wrote:
> This is the first email you've received from this external sender.
> Do not click links or open attachments unless it is an email you expected to receive.
> The win-dmp tests assume the Windows crashdump code is built in.
> CONFIG_WINDUMP is only "default y", so a --without-default-devices build
> that does not select it gets the win_dump stubs, which reject every
> win-dmp request with "x86-64 Windows guest dump not built-in":
>
>   - win-dmp-unavailable asserts that the error mentions "vmcoreinfo" and
>     aborts on the stub's message;
>   - win-dmp-available can never see win-dmp advertised, since the stub
>     win_dump_available() always returns false.
>
> Factor the failing win-dmp request out of win-dmp-unavailable into a
> helper. win-dmp-unavailable keeps running in both configurations: it
> only requires the "vmcoreinfo" wording when the real implementation is
> built in, and still checks that the VM stays usable after the rejected
> request. win-dmp-available uses the same request to detect the stub and
> skips itself.
>
> Fixes: 62ef6152ab4a ("tests/qtest/dump: reject win-dmp without vmcoreinfo")
> Fixes: 49854252fc9f ("tests/qtest/dump: cover win-dmp availability via vmcoreinfo")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Rohitashv Kumar <roohiit@amazon.de>
> ---
>  tests/qtest/dump-test.c | 50 +++++++++++++++++++++++++++++++++--------
>  1 file changed, 41 insertions(+), 9 deletions(-)
>
> diff --git a/tests/qtest/dump-test.c b/tests/qtest/dump-test.c
> index 30c95a3528..a830e31d10 100644
> --- a/tests/qtest/dump-test.c
> +++ b/tests/qtest/dump-test.c
> @@ -180,19 +180,16 @@ static void test_dump_invalid_protocol(void)
>  }
>  
>  /*
> - * Requesting win-dmp without a Windows dump header in vmcoreinfo must be
> - * rejected with a clear error -- and must leave the VM usable, rather than
> - * produce a bogus dump.
> + * Request win-dmp on a guest that has not exposed a Windows dump header,
> + * which must fail. Returns the error description (caller frees).
>   */
> -static void test_dump_win_dmp_unavailable(void)
> +static char *win_dmp_request_error(QTestState *qts)
>  {
> -    QTestState *qts = dump_test_start();
>      g_autofree char *tmp = NULL;
>      g_autofree char *proto = NULL;
> -    g_autofree char *path = NULL;
>      GError *err = NULL;
>      QDict *resp, *error;
> -    const char *desc;
> +    char *desc;
>      int fd;
>  
>      fd = g_file_open_tmp("dump-test-XXXXXX", &tmp, &err);
> @@ -206,12 +203,38 @@ static void test_dump_win_dmp_unavailable(void)
>          "                 'format': 'win-dmp' } }", proto);
>      error = qdict_get_qdict(resp, "error");
>      g_assert_nonnull(error);
> -    desc = qdict_get_try_str(error, "desc");
> +    desc = g_strdup(qdict_get_try_str(error, "desc"));
>      g_assert_nonnull(desc);
> -    g_assert_nonnull(strstr(desc, "vmcoreinfo"));
>      qobject_unref(resp);
>      unlink(tmp);
>  
> +    return desc;
> +}
> +
> +/*
> + * Without CONFIG_WINDUMP (e.g. a --without-default-devices build that does
> + * not select it) the win_dump stubs reject every win-dmp request.
> + */
> +static bool win_dmp_not_built_in(const char *desc)
> +{
> +    return strstr(desc, "not built-in") != NULL;
> +}
> +
> +/*
> + * Requesting win-dmp without a Windows dump header in vmcoreinfo must be
> + * rejected with a clear error -- and must leave the VM usable, rather than
> + * produce a bogus dump.
> + */
> +static void test_dump_win_dmp_unavailable(void)
> +{
> +    QTestState *qts = dump_test_start();
> +    g_autofree char *desc = win_dmp_request_error(qts);
> +    g_autofree char *path = NULL;
> +
> +    if (!win_dmp_not_built_in(desc)) {
> +        g_assert_nonnull(strstr(desc, "vmcoreinfo"));
> +    }
> +
>      /* the failed request must not wedge the VM: a plain dump still works */
>      path = do_dump(qts, NULL);
>      assert_valid_elf_core(path);
> @@ -264,6 +287,7 @@ static void test_dump_win_dmp_available(void)
>      g_autofree uint8_t *note = g_malloc0(notesz);
>      Elf64_Nhdr *nhdr = (Elf64_Nhdr *)note;
>      WinDumpHeader64 *hdr;
> +    g_autofree char *desc = NULL;
>      FWCfgVMCoreInfo info;
>      QFWCFG *fw_cfg;
>      QOSState *qs;
> @@ -281,6 +305,14 @@ static void test_dump_win_dmp_available(void)
>      memcpy(hdr->ValidDump, "DU64", sizeof(hdr->ValidDump));
>  
>      qs = qtest_pc_boot("-device vmcoreinfo -m 16");
> +
> +    desc = win_dmp_request_error(qs->qts);
> +    if (win_dmp_not_built_in(desc)) {
> +        g_test_skip("win-dmp support not built in");
> +        qtest_shutdown(qs);
> +        return;
> +    }
> +
>      fw_cfg = pc_fw_cfg_init(qs->qts);
>  
>      /* with no guest note yet, win-dmp must not be advertised */
Reviewed-by: Denis V. Lunev <den@openvz.org>

