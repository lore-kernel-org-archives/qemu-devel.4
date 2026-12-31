Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90C4606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 03:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=HwzYZgF+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj71o-0007e9-To; Wed, 30 Dec 2026 22:40:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xj71b-0007V9-5d; Wed, 30 Dec 2026 22:40:25 -0500
Received: from mail-japanwestazolkn190120001.outbound.protection.outlook.com
 ([2a01:111:f403:d406::1] helo=OS8PR02CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nutty.liu@hotmail.com>)
 id 1xj71Z-000769-0U; Wed, 30 Dec 2026 22:40:22 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RYlzC+ne+DqvOKIC7txE/VrIUnCXT1Rh9Bg6g1YStPVTFiNMMAcxV+N5ohUeBprOFfoQY2R4jXylfOfR5PPRNjiob5jACw0o/5lZCkFHRRuZV/9Ycl0YfRumscw0E/guW0pKiblviGB+KEC9qASFawnjbOCSZSe8Cyn/CeQS/Arh4QWo3o0GpU5X2MSLpKaTlDkWza8lLQkcI1JbKpMONKlXLx7vnrJ3MGWrvl5zA4jTS8jYqdsHtHVfiJrebnl74DBN7F60Z8EoFW3ngw04YE+zS2tYsEfS+qtVEofI0ZB170AVZu3zb434QfxhZIOT4lvm15fKC9D+EC0lx6+qlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ejQ9T2OCwqD3gHUcLlBGmD+zmzfPzdqwhxr5K12MaWw=;
 b=OEyhc5x6bOZvzJKut5NRnJYPI8HQ/AM4xM+qIatozwndQ/je8ICCzoQ6/Rx3PzCsEHQodHi8JJIytljzPAGfFqf1ECR5STI4SzGIDAh8aYBDRSX+fo0+3m0TtoD1Bw9TF/W+QF917VDGxsEPaDbP2jkkuwrcfu9mK6OXSh2aGBK3kdlUy9TYqReqSacXrC2X3zN2mC0RfvpNxrrNLWdBqZZBSeVUzCEt28MsXDwzF7eXFsTSew7tO4gDfaRQ1+bVq2ejXQc4PZW1Uc6ji9WnYkd9ioB6GUdBWmaiJafy0qacs7alvzVR7wW4VaIAubTmI0znZTj+OzaVYCCBZkPFzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ejQ9T2OCwqD3gHUcLlBGmD+zmzfPzdqwhxr5K12MaWw=;
 b=HwzYZgF+NVI4Ey9x+H0GSBzW5Jz0L7Rr1tqL8alkqDfFTq5Xxft/GpcAJsXpxWtc/7eyZNcMA237HoZECOF5jtq7pLJr8UUEEFIME90gDMRmheahrhlE/rDN7mJpsk14Ri9OKvmVCLxj0o5zSULZnfMrJIyQq3NT4mshE7EdewzWEutBGw0ssQyi27pZJ/WEPmoBNrzDfPkFuKqC/MgYvkBTguNL9kdEhQ3MsyWJfIPPABS/Mw9tnZtlSGPvX0W8QiHO8xD6PVPWAhXTkEeHBx0zg+6DtsN9zHa2Jfd813zCO7Y8tKyqf8D1FqdaQhuazysg2evWtLcGACh7a+b1YA==
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com (2603:1096:405:40::7)
 by OSQPR04MB8873.apcprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 03:40:12 +0000
Received: from TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230]) by TYZPR04MB7491.apcprd04.prod.outlook.com
 ([fe80::a450:2576:3b21:6230%6]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 03:40:12 +0000
Message-ID: <TYZPR04MB7491FDBB87BDF468A08AA00CF32FA@TYZPR04MB7491.apcprd04.prod.outlook.com>
Date: Thu, 31 Dec 2026 11:40:07 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] tests/tcg/riscv32: Test VS timer interrupts when
 toggling STCE
To: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 qemu-stable@nongnu.org
References: <cover.1798585424.git.zhengxiuyuan3@gmail.com>
 <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Language: en-US
From: "Nutty.Liu" <nutty.liu@hotmail.com>
In-Reply-To: <1be9c2a65908c8f626ac9eeb45fdfd707ced901a.1798585424.git.zhengxiuyuan3@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2PR01CA0191.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::6) To TYZPR04MB7491.apcprd04.prod.outlook.com
 (2603:1096:405:40::7)
X-Microsoft-Original-Message-ID: <4c082fec-3d70-41bc-a4a7-a52d6b97349b@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYZPR04MB7491:EE_|OSQPR04MB8873:EE_
X-MS-PublicTrafficType: Email
client-request-id: c9b60e6b-f516-4934-8705-7ae47000c67e
request-id: a03f7d00-3683-45d4-ff89-08df66efc62e
X-MS-Office365-Filtering-Correlation-Id: a03f7d00-3683-45d4-ff89-08df66efc62e
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|12121999013|22091999003|24121999003|23021999003|19101099003|15080799012|4140399003|25010399006|8060799015|5072599009|19110799012|6090799003|51005399006|261223233016899003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?SzhDcy9BeGdOSTRuajBUMnFpT0J4Zy9BQlFnUW02RC9ZeGZkNElrbHRZOE1P?=
 =?utf-8?B?djNmM20yd3Y1bGgxNHB2MFM1TTZzMGpLWUhEV3ZWOU43VHlGOWxpeklGYTFw?=
 =?utf-8?B?THNKemZ1cFpKRENJOW9sazZKcWZjZlp3YnV3YVNkOUNEYXhmcDRnREVqTllB?=
 =?utf-8?B?YUVDOVdGeTZqMHdpMEIrVmREbjJhKzE4VTlvcGZmVGFMc204czh2NzloWC9F?=
 =?utf-8?B?ODV4TU9kRGJGMDBVWDlDSkdLbWFTS1RyRndWSVRTZDNjcjZTTlIyY3YxMU1w?=
 =?utf-8?B?NVg2dFNBeG1tNXBRNkRNWnFKYlIwZVU0QmdkSjhLNTFzQW0vcVpQUlkzZXJQ?=
 =?utf-8?B?ZFhWN1lNQmhFdC9RYUZpV2s0TGRYN0IwYytuS08yV0tCM24rbU4xQ3QvRVJD?=
 =?utf-8?B?ak5WdFNYbnF1UWttQk41emppckQ0eWlIYWFmeUZXK20zUUtZcFdjNmNXcjNa?=
 =?utf-8?B?cjNncDF2U251aGdzYjNSYUFPUnFYaVJUVzVhYjJSTGhZNTZsdFRtSW42K2JR?=
 =?utf-8?B?L2hiOHlQTUtidHVTNzdIUU9QdlNwY1F6YXpVeE9mdEtwQzQ4WmJQV1R5SFMr?=
 =?utf-8?B?VDFoZ2hzNlVISWFWWmpuRGh5VjlpeUNPUzdkNTJyU2VhWnBLV01KMkNEcVU0?=
 =?utf-8?B?b0E0U2RRcmxDcE10U1BYSkp1VTBHeTF1NGZSRUtvR0tUcjdVSHR3NE9qZUhy?=
 =?utf-8?B?a3NadEpVQWlOakxmVGozN2NPRVRwUnExRjZEQ05iV3JxdkYvYzNvUVZVRG1m?=
 =?utf-8?B?MWp6OHVhcTVhUVphRFdsOWUrcDJmUm1DWXpDQnFqenI0KythZ25JNjZENW05?=
 =?utf-8?B?WFRkZ21mSFV1SHNnek1MZ1dvNnk1ZUd2d1kxNFdadDNscTlzaHRvUHFwWXlO?=
 =?utf-8?B?cHZDeVo1bk1LdU8yVzE4VDhSTVpoSDZadG1rT0hiRTNzTGI4dDJKVlFiSy9y?=
 =?utf-8?B?WHAyYlcyVDFLd3d6QVhZNHlCWWpiMjNmYXo2SzhWZ2ZDZ0dsZ0xzWEVmRTll?=
 =?utf-8?B?UUFDczJTNjlhZmZpTTc5MHNrdW5vendaZzRlcmNTZU16YkUxZFNvRnREeThE?=
 =?utf-8?B?ZlpnVGhOTFRkVVo1MjE3L3dpMHJ2REJaUjlTVExaWnFBbVFBcjJUZ1gxMm9a?=
 =?utf-8?B?bjVBQjhhVkVkeVZ3WWsvV08zU1BXdnBzS3RDQ2xFbXlZOVJjYUFCZ3AyMUpj?=
 =?utf-8?B?d0NLL3diaWF4Wll2VVE0WG9iL3NWWXp0ajdwTWdVMXRTSkNXVGtWVFFXU2Ev?=
 =?utf-8?B?WGZtaVdCSUZLMVZyS0dMTDYzbkU4Y3krOEpnUWgxTXFiMWUycVFZTkk0WXlR?=
 =?utf-8?B?b25ocHdhMUx6N20reXZheE9GRGo4ODNBbTB0TFpJc3RxU1NOSmQyNklWaWxG?=
 =?utf-8?Q?HqsnHcWUx8UqwsKBScs2jVtnh8WO5aYE=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEVtWDExS0dmdTcrZG9keVg5Ymkxem5xRmxSSmRHNzFLaWJZWGJVMnQzMmpR?=
 =?utf-8?B?SUtMb1dmZFFYb21EcWJjUmczZUtxbXU3VkIrNGZadzZNVTEvckI0NWQ0SnZj?=
 =?utf-8?B?bTlWMWdOTjZmUWlIaHVuN0JnU28vWmhycWNhY1Q0ZE02R1NoWHBiWXl4OWkz?=
 =?utf-8?B?cEFxZ2MwWFNhQnVaOUtBRkdwRi9Ia0xBT0R2RzlvdGgzcTVaU1ozSkUwTVRm?=
 =?utf-8?B?ZTZwek42M3BJV2lOUnNiQThoZFd0aEc1cUhmRDJQY3pJN01USWdtOWFWN3lx?=
 =?utf-8?B?dlJVeUdESENwWGh2MDJ6S1BrOExsNVUrT3UvUDMzZnl6YlJBVEtjMDI1cVpT?=
 =?utf-8?B?ZVpHalVXNHh3T1VGejY5emVmMUtlOXhXZndKeXFWUmUzNitvQ09vTkpmU0Uz?=
 =?utf-8?B?OXJpcmpaLzVTZVo2ODAxRXNVTUNRRUdzdS9HYm4raHp0YVQvcFRLeWpqTzZ5?=
 =?utf-8?B?cTEwM2FWZ2FkTjEzWUhFRDNDbzl2M044R3g1T0hONzNRSFpjemRza002cFJj?=
 =?utf-8?B?RmJvVGJIQmQ2RzE4STVYRWZsVEF1MmUxdU04aGcxN2R3ajYvQjF1dlVsblVu?=
 =?utf-8?B?ZnNiT1NsZVU4MW92bWJTWWZUTVgrVW5EUWJpdXdQZituMTllUENFaXdFV1JL?=
 =?utf-8?B?WFJwS0NONFk4SnhjaHArb3U1bm16Y0FSUUViNWpxc3JMV0g5eGdVOUV2Q21y?=
 =?utf-8?B?ZlpsS0VERnFHOHRZOGFaQ0dQMzZ6Nng0V0NvNDczdXhXcEdRcVdMeWJFdURD?=
 =?utf-8?B?UWZpUnU3NEh0VDdJUjdiU01nM1BPKzVzSkFyQlYxUFpDWE9GYkZsaTdOejNt?=
 =?utf-8?B?L0xZSEZ6MjUxNUxQRHlBdWJ0ZEx4QVUwSWZFaE85QnpkMVVkTHJQaW1BdjVO?=
 =?utf-8?B?QXVVRUtGcmpnOWxmSzIzdExDTmtjbWMzMlkzaTFRZXJqUStJQjVWbDhHeGJa?=
 =?utf-8?B?QUxReHhoeEp1TFhIOCsrT3VUN1BqT2RyMTdGZ2tGcDdpQVp2ZCtmdUxXWWhG?=
 =?utf-8?B?RTBvaDliNlN3WjFPZFBCUithSlltYW9udEtpaTRKQTBhNVQrakRmY1EzVmhz?=
 =?utf-8?B?RUxqMTQ0VGtXSm5kMUh1WjczRkxtd1VPWmtmRlRYdVpvM2sxaG5EVWwrN25H?=
 =?utf-8?B?VVF4MUhIdXNIVm9ucFp3emI2OW9OMUJzZVNRak83RE9SUHl6UGRoSTBXSTFx?=
 =?utf-8?B?RFMrUi9uWEFOUWc4cDJ0cnZ4aUhvc0RmeVQzcGJTeG1kSGZ2VnpMSUFLbUJT?=
 =?utf-8?B?REpkTGpKMEpYYjY0MnplR0dUTVIwWFU0VG5WbVFoeWpjd3J1QXRxbWlneXFm?=
 =?utf-8?B?cXRkSzVtMHBwdGZkUFE4eXJxT0ExcVdjcDd3bkxWcVppVmdGL2oyTENtVmo5?=
 =?utf-8?B?dkhYWmFRVzdTUzE3ekZ5YTZjdkd0ZzVHL1RIVFl6SU5aZWxhQlFncFM3akNK?=
 =?utf-8?B?V2U5WVM1eUoweVNqTHI0L1BFNjRXSStUaGRTVG0zSGRhK242b0tUSHpHZC81?=
 =?utf-8?B?LzNDbVdZTnUyK3JsSUJxTUg5T2FyRDIyNjIrcEdRRlcxM2FFMWMyVGZXbzR6?=
 =?utf-8?B?MlBIZ3BmM1lqTzR3TTFFQlRVNkJiaUZuSVdrdm1IRHZQK0tqQUJVSE00UTRN?=
 =?utf-8?B?emwyQXREV3dSMmI5d2M4b29uQW1hWTBkWVZsYVQyWTkrNWhORFlGOFR1aE5W?=
 =?utf-8?B?N0tnRGtXclVRNHlWR2xYRXdCcFJ6ZFpDT0luejIxc2lBRkhKOUJZVy9YZDR6?=
 =?utf-8?B?dFpKSDVvc2NzME01UG5GRjFiS1poTzBIUWw0eDZuZXQvaU90R3dUb2FjeUxn?=
 =?utf-8?B?SWhzVk9xMVRPNFlDTTcrY1o0Y2ZPeU1NTmZnSy9DSmt4SFFlSFhUWXE1ZXZI?=
 =?utf-8?Q?QR2S2gewh+rWc?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-c3e7a.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: a03f7d00-3683-45d4-ff89-08df66efc62e
X-MS-Exchange-CrossTenant-AuthSource: TYZPR04MB7491.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:40:12.2047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR04MB8873
Received-SPF: pass client-ip=2a01:111:f403:d406::1;
 envelope-from=nutty.liu@hotmail.com;
 helo=OS8PR02CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/30/2026 7:37 AM, Xiuyuan Zheng wrote:
> Add an RV32 regression test for GitLab issue 5146.
>
> Set vstimecmp to zero while henvcfgh.STCE is clear, then verify
> that mip.VSTIP is initially clear, becomes set when STCE is
> enabled, and clears again when STCE is disabled.
>
> Avoid rewriting vstimecmp between checks, since doing so would
> trigger a timer update and mask the original bug.
>
> AI-used-for: tests
> Signed-off-by: Xiuyuan Zheng <zhengxiuyuan3@gmail.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks,
Nutty
> ---
>   tests/tcg/riscv32/system/meson.build   |  5 +++
>   tests/tcg/riscv32/test-henvcfgh-stce.S | 45 ++++++++++++++++++++++++++
>   2 files changed, 50 insertions(+)
>   create mode 100644 tests/tcg/riscv32/test-henvcfgh-stce.S
>
> diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
> index 44388af..400a93b 100644
> --- a/tests/tcg/riscv32/system/meson.build
> +++ b/tests/tcg/riscv32/system/meson.build
> @@ -23,6 +23,11 @@ tests += {
>   }
>   
>   tests += {
> +  'test-henvcfgh-stce.S': {
> +    'cflags': cflags,
> +    'qemu_args': ['-cpu', 'max', qemu_args],
> +  },
> +
>     'test-mstatush-mpelp.S': {
>       'cflags': cflags,
>       'qemu_args': ['-cpu', 'max', qemu_args],
> diff --git a/tests/tcg/riscv32/test-henvcfgh-stce.S b/tests/tcg/riscv32/test-henvcfgh-stce.S
> new file mode 100644
> index 0000000..5eacfe8
> --- /dev/null
> +++ b/tests/tcg/riscv32/test-henvcfgh-stce.S
> @@ -0,0 +1,45 @@
> +/*
> + * Check that toggling henvcfgh.STCE updates mip.VSTIP without another
> + * write to vstimecmp (GitLab #5146).
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define ENVCFGH_STCE (1 << 31)
> +#define MIP_VSTIP    (1 << 6)
> +
> +	.option	norvc
> +	.text
> +	.global	_start
> +_start:
> +	lla	t0, fail
> +	csrw	mtvec, t0
> +
> +	/* Set an expired compare value while the VS timer is disabled. */
> +	li	t0, ENVCFGH_STCE
> +	csrs	menvcfgh, t0
> +	csrc	henvcfgh, t0
> +	csrw	vstimecmph, zero
> +	csrw	vstimecmp, zero
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	csrs	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	beqz	t1, fail
> +
> +	csrc	henvcfgh, t0
> +	csrr	t1, mip
> +	andi	t1, t1, MIP_VSTIP
> +	bnez	t1, fail
> +
> +	li	t1, 0x5555	/* FINISHER_PASS */
> +	j	finish
> +fail:
> +	li	t1, 0x13333	/* FINISHER_FAIL, code 1 */
> +finish:
> +	li	t0, 0x100000
> +	sw	t1, 0(t0)
> +	j	.
>

