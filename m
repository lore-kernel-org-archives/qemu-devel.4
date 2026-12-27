Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D726606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 01:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=UGZzoZ1A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhcfM-00058B-4N; Sat, 26 Dec 2026 20:03:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xhcfH-00057V-K0; Sat, 26 Dec 2026 20:03:11 -0500
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xhcfF-0003Bx-O3; Sat, 26 Dec 2026 20:03:11 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xo/U3Si4qX/xdUsZOrBdABHpUSvV5ZF7RhqKviFD/n+FfZXIgYBy/ffxcyqTVgO8W9QpoqkGc76LsbcIwJbEJlXbZDYE8vZhPg/7Rj2qeDifF2tdJj9cI2XTsvhrtkW05iDraCIJsYo/8FSj5DRx+VKi82/69W+9D7N8+Mv36G4nE384dOxydoL21ShK9VPR93YsKemNB657ACJrv9aMmEmtvqlA+1iarAhy31h+Y71ejyKscudgUZpWjbR/UGEodUJBEVEJYWw24rRpry5e6bqSconphLevD3c3RsN+lSC8B5ttfB6mmmLlUXSVg2UtLesoDpLBTNylKRnQILSCPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R4hGJNScBpWFKCxKHZwNMYhz2tCdwSsMnRQay17wyJE=;
 b=MubdIPpQvtslX2o/MSfMmjC7pK9j/o4t074P9GBf/q1TDRuIEEF1Zoa4Nm9s61WI+EsP1KEx7l++zg9c3h+CKQhZjGf6HDl6owT649CGp18OuzE1l/5Tv/eiYBocdxbSN7YgyCvPvQKE6aBf0mpg7JGJQrWcMOHy3bwlqM1YnecNsqgi4xhgKU+d7YQhXy97E5tFJqOsr4w5MxwwPB20zXhKun7iLTEG6jCsGSMgGLfXMCeB72KCrBK/0q1DTx6kp9Ff04pEXgkGhBEkS9NGed0O2uXx2rt874Ud4HzAuS2Jrrdw8QDrSJJKXUuAARmTnXSiz3lLljVjosVefVimRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R4hGJNScBpWFKCxKHZwNMYhz2tCdwSsMnRQay17wyJE=;
 b=UGZzoZ1A+fa9xt5af0gnbai9HZelwZN98t9EY8LrZFeH7Ffuiyakn7lQXMv4oCupht/BPO8+EzDYg+oreSr0HuFsrkY4UP9yQm0S34o80G/TtjEXe6ifHiokpIswBym1VoKCawbctmwsdA8GHDpLpv+rRTjulVIq02E737tek3f3qLAS64Im/f+Dm5NbsbMfW6I/Lz9ZdO5UUgZo9VvcwE3JZKoVeHpY3KlyuxLlp4i85QtnL6u3HBCkC3Lx6LDZSe+alZ5XMwRdbgPhnuL+M9B9BQ6AoyxaXJsWhpusGAgC6CKTu2l1FfE2yLG9N3YGBzFNaKMzQFjzaPES4Cr0eQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by MI3PR08MB726700.eurprd08.prod.outlook.com with HTTP via P2P;
 Sun, 27 Dec 2026 01:03:01 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 01:03:01 +0000
Message-ID: <698012a3-994e-4fca-89f4-6f787177032a@virtuozzo.com>
Date: Sun, 27 Dec 2026 02:02:59 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] block: fix block nodes inactivation order
To: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>, qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 eblake@redhat.com, vsementsov@yandex-team.ru, peterx@redhat.com,
 farosas@suse.de, den@openvz.org
References: <20261223204317.36139-1-andrey.drobyshev@virtuozzo.com>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261223204317.36139-1-andrey.drobyshev@virtuozzo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR06CA0179.eurprd06.prod.outlook.com
 (2603:10a6:803:c8::36) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|MI3PR08MB726700:EE_
X-MS-PublicTrafficType: Email
client-request-id: 04165024-c85b-4c29-aa6e-440fe9437c2a
request-id: f6fa5ffc-39ec-4338-097d-08df63b5274e
X-MS-Office365-Filtering-Correlation-Id: f6fa5ffc-39ec-4338-097d-08df63b5274e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|261223233116899003|366016|23010399003|1800799024|56012099006|261009223027099003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2L4vmdFWPG9KChGQBeIUvg0L4toJShTodiXVZYkt2zXasIxiUk2cZGDQgj/UGYeV5J1VqUX+ZAPHdIlgLG5sGywIM71FfxRrjR6r1Zvk2DDy0kaViT5jjhW8tkCZhgfUubdFyyx+2882IffPYlyDyPRjzs4oUtlDEYVbzL9Om/6kt83/fRVnc46nUAJqfUE6H2vHb9ct9Chk2x9k5mljHYN0Q2LMEj/qE/vfGD7C9sCGKZFYQ/PuMNs94KYGLPhZWLGwWZvefW/nZW+z3FeUGxU2974Lf2+R+kU7aXfajThtbKSflTCrUbLkRL2ta1cWFSSJvjHv3nU8i+xfw0URT8JocJhl3ZDGR4lg672YyxWZKykY86caVGPptF+KGC+vrRqJLqpnHIlefSCl6M+ABxg15FVHAzjwcJahkM1vRGG1IAXHiyvqX7aEjnOuSTnGZookAFoP0SSFPICBnrDym1vx42FA+vQyUWSq146Zh3Q+59QACS3mPy48mKGJ3U8HMbJj3kJ+jlSf9ZrxEp2WZLUzPLrH4C6le+81BF4gz5rNsKEBIA6qTX5sGiApdq38zGT4f53AeMxzvpSyA+Nocc/UvhhJVxcwdwelb8YdqWtPjPdtDnYttDprYbIGz/y35jlBCmXbnWmsPj6voKopuwDP7M+oZ3m8EhHM0iKHTYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L3RxTEVYMW90UjErL0RJRkVqSlA4ejUwVHFhVlV4NU5iVzJPVzBROWF4UUJv?=
 =?utf-8?B?b21kUUxaeWxVNEg0SnN3c2xQRE9ZOG9DRXRjK0htdkU1WCtwR3N1ejBVOHo3?=
 =?utf-8?B?M29oeStlYnlTYzZQOEpEaHdENVd6c0pjemo1bForYnBSNHBxRFM3TnpCOFRs?=
 =?utf-8?B?ZDB3L0pRN0xPc3ExT0pmLzQ1bjdQSnRMQlkyYmorNk9QWWlQRHRuWlFpRDJr?=
 =?utf-8?B?cHd4YWI4K2FyZ051TnptdERFa3pUUENjMnBwcXd4d1lIVjdhWlQwNW1NWmMy?=
 =?utf-8?B?dHZ1ZDFRV0RQei8rNGVmaStIaGtrTHFjUGsyLzJscmx6WFh0aTJqc2R1UUJN?=
 =?utf-8?B?eTFXMHBwK2lpaWx4b1lJeGJ2bU9VMTlFb2VCMExRckhIVXdCdVlHY3hFLzVp?=
 =?utf-8?B?b1Uyc0tzem5jOUxGMm8xS09PU2k5TXlQSXNNSkNJYWVsd2FLUDQ1WUxVVHZN?=
 =?utf-8?B?cGI5V1B3bE93WFBOUDV5TjRhWWRtWkRKbERBRG9OUzB5bjNHeEd6SUdQaU5O?=
 =?utf-8?B?Wm9ZMWNjZnJsOGd6ZE40RnhLVjZFSUEydkNFTmZhRjEyKzRZZUkwTGFDWVV1?=
 =?utf-8?B?UnVZNmJ5bVRhajZGQnA3Vm1lZk5ia3NON3k0dXFrS3p2R0NVL1R1K2ZtQ2lk?=
 =?utf-8?B?NThUTytjQlArK3RvVWxocjdjMFU0bXFFZW5qVThkQ3BEaEVGQmNaaGQ4YVpQ?=
 =?utf-8?B?di9GQUZ2ZUpmSWEza25UL2lORnNNN25hMjN5QXJYT3BEbmtSK2ltdnBrNGtD?=
 =?utf-8?B?dkFWZkgwd29tQjBndXRDRnFqbm5OQXFHbWtaMUFLdDhnSFp5ZWk2Z3AvWFdD?=
 =?utf-8?B?dksrOWxzZ1ZPSlhCbnlMUDQwQTdJWnhOV0ZNbHdkeHk0akQzc004VzZTZ0J4?=
 =?utf-8?B?b2tPYzczUmt6V1hDeFRPYmo4K0VmOEZqTC9UUDBldGlNT3lpNElDNk5OOFI3?=
 =?utf-8?B?ZHhoclJTZVkwK3ZOUVNycjdJd0tUUGFVZk11ZUdXRThOVTVRVDBYQmplWk5D?=
 =?utf-8?B?Y3BqRysvN3BvYXUvVzF2YWZMTU14V1dhbE1rNUZIU1UwWk9pYlMxa1Y0QTNz?=
 =?utf-8?B?Q0dQMVlud1RhUXBwR3YvQTdHNGZGVG1JbS9TWjB1TTZyZlFPaFptM0NUcm9l?=
 =?utf-8?B?Tzd5Sjc4a2ZpOWlqekxkL3hBN3k0bGp0YkN2ckpocDBXUll4cStVWmVLWmdJ?=
 =?utf-8?B?RVdndkhmNnkrbmRXU0cwSTJmVzZTcHREdWV5RHQ1L3QxNDFBc2tvamN4Y25r?=
 =?utf-8?B?N1pYOHpCeTdIeWhhdHN5Z1UwTExhMG1HYk5DWU5vQXUyaklQaUhiNk5MVExx?=
 =?utf-8?B?eXRIQzJkRXA2QSt6bTRDQ1lpWktSOFJKeFpVcTYydEJmZitmUE5mb29kSnI2?=
 =?utf-8?B?cGZ1dmpaKzUwaDlBZU5INzVZbW1XUm9Oc1VQTU9jdExLQ0VrTjhtNTNTQVd4?=
 =?utf-8?B?OHU3ZkRzRENsY09Qcjc1d1MwVytBOEpoZWlENy8rdEVGa2MyaHBkdDQwNkk2?=
 =?utf-8?B?WU9tNzNQTjJ0VFRVWUZ1RnNTRWFSenByYTBrWGIrNE4xaWNYd2ZNNmJaNXBT?=
 =?utf-8?B?aGhQbnpPRkhuSFlWQUhRWGhEZFFYUUJLa1dyRXhRWmtJVWJMYTl4SUNmU1dw?=
 =?utf-8?B?c05vcHRDN0tkRkdsYzBlaHAxZ2I1dnJuMFVGOCtBTHJ1aE5saTRtaVJBb3lz?=
 =?utf-8?B?Mzl3MjdIK0RldnlZUm9JVnB4ZWJiVGhvdmNpTGtHaWR0YmpMOWZIVVhtdUZI?=
 =?utf-8?B?WXNwME5ZcHg0WUVYVXZkeGl1a0w5NXRKVW90b0g4bkNHR1E1MVZhWmlYNzdn?=
 =?utf-8?B?WWk4WWZVSTdRODJsU2tjY2sxUmU4ZWNXZURyZkt6alNLamdkZk9ueXptQURQ?=
 =?utf-8?B?ZFNCNWtDd1ZPSWdNaFE5UXduWHE3SjNoZTZBRWhpWXZCOGFrVXM3SFoydDF6?=
 =?utf-8?B?eERFT1BiZU9XNVVHK3R0b1A0dmp1OWxoN3R4RFlWU1JKZ0d0TmJtZnVGQ1RH?=
 =?utf-8?B?NkhqUHFaMytaallhVUcxVzdWTTE5TjljK2ZTdWp5ajUrWUVlbTduUVplOXUw?=
 =?utf-8?B?SWRkdGoyQUxFa0U3THlkOXlIclhOOWdKclNkR3NCSnFSVHMwVXRRREs4c254?=
 =?utf-8?B?dU9QWkVCaHFwRjhaQ1hHN1VzZ3RIMCtOZlI3dzRDc2RTQ3lVbmlaUEplaUY4?=
 =?utf-8?B?K29peElEV3Nkc1JUNWJiRFYxbm5yaHFId2VZL1g2a0tXSnFBQlFRaUd1Q2Rr?=
 =?utf-8?B?dVFmZ1A3RVV6MFBZK2hoeFNSR1Jsem9oQnZydzRycmpVWUtNZi9maGxiZ0VC?=
 =?utf-8?B?OGZtYkJQSTFObnJNK0h5NndkRGwwSFlHTExrZFIyQXRSSm56dDZ5VkpFZHEy?=
 =?utf-8?Q?fXhUW3aGjrI9SiIVCttL44UCOT+PnHe55dNKq5o3keRzo?=
X-MS-Exchange-AntiSpam-MessageData-1: St/2XeextSNixw==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f6fa5ffc-39ec-4338-097d-08df63b5274e
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 01:03:01.0954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YbWRzvxtDkJqkrtbGFWlPKQA1jghy2MieMGneK29geNcOYd9FCdyKGeaxSoN54Ixm5ySSGQgh6IPb4U/9J6dxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR08MB726700
Received-SPF: pass client-ip=2a01:111:f403:c200::5;
 envelope-from=den@virtuozzo.com;
 helo=DUZPR83CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

On 12/23/26 21:43, Andrey Drobyshev wrote:
> These bugs were found when fixing parallels block driver, but turned out
> to be generic code.
>
> The 1st overflow bug has a clear reproducer, but I haven't included it into
> iotests as it required lots of disk space (at least 1GB of Format Extension
> cluster, in practice close to 3GB).
>
> The most interesting is the 2nd patch which flips inactivation order of
> block node and its parents, along with a regression test.
>
> Andrey Drobyshev (3):
>   dirty-bitmap: fix multiplication overflow in serialization coverage
>   block: inactivate the driver only after its parents agreed
>   iotests/165: check that bitmap doesn't disappear on failed
>     inactivation
>
>  block.c                    | 30 ++++++++++++++++++++----------
>  block/dirty-bitmap.c       |  8 +++++++-
>  tests/qemu-iotests/165     | 30 ++++++++++++++++++++++++++++++
>  tests/qemu-iotests/165.out |  4 ++--
>  4 files changed, 59 insertions(+), 13 deletions(-)
>
Reviewed-by: Denis V. Lunev <den@openvz.org>

