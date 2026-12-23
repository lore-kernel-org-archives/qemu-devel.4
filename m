Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D83F606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=ZtT5EhUz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBU-00023A-Rf; Wed, 23 Dec 2026 15:43:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBJ-0001yy-Qz; Wed, 23 Dec 2026 15:43:30 -0500
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBH-0002dr-Vn; Wed, 23 Dec 2026 15:43:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GziSvyf/wHuYzQDKCCJOwc/rNGoJiTO82l59SJDKRHdmDIrilVrNiiwbKYd40Yg0osWC9uHJUS03u0RhUGslZei5SevcSBcCmH/k9nqDyN59ASJRYurEMLhQSC7nRDuy5pqpZerI4qxi+HS+Hu9F13pv8NlTmfJ2J4oo1WUIwvLmH4RNqVdZfbHy2u6QK3DdOjEg5GsbzGdikGP6cUcvaZRomwfaMH1oS7Yx5pp4UAoEcvWK6bVv46dBMBCQbz8fBZEiXlNrk1tWKpitd27KaBYm6PIdU7QGAP0HYM2pXEktnkCQk5FSAxSBw2A/Mh6+Akr4T2pcIFlzVg8iPr0z+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y9xPeUydq5yiDk8vYJ3CaEjAZZ0/qnNTlZTZh0pkbMw=;
 b=hnXDsvM5fe2toi3Zw0GkQw5ZgJosVAKc/con76oiGlpN2zAkZo5+HG+DA+kkHKXy+rWRYxToEzEpuNctXRdJh1Jri5gUECKaiOdCl6L+qxWFFgCH+lxnoifG2TQtWUHfudosAayZJPDPs91Fh+K5Lj3kWYwT3oPsa7MBQYNPb8/t3CDgX/siJMqz1megte4j0AaQnSTnR7hSMxfE3qRaSD5AyNd6IK+kGM3iktrotdbKC7AS7EOC7E830MeTEHeBy+JbF6yjlPyz20NaDggY33la1eWOOey2OJovpZVt4rYjZF0mJsBlKyzIz009SzL1f9KfT9V8kXD19oV4SINOZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y9xPeUydq5yiDk8vYJ3CaEjAZZ0/qnNTlZTZh0pkbMw=;
 b=ZtT5EhUz1p+8OZvgAEwvb/MNRHToieRSC/ml391B8l9iw1pVJ1G7j7hQ7WJfuk9a0NulDXe4DWpK04jPnT5TTAm1QTmDqTcUHprGWmOdeG34L4yhaiW8AMtVaWlaxfqvPbpUSsWwlTofaNGeAnoOnDobn2muhjiGRJSl94OEQ3jns/ghpg4H0OabLvD/ot8KY3hiDahPU+sEMjHMcu3WgZ/zab169UNdDujEpGC13GDlAkjN02ByhMxyyA5LW5hYgZVgu2diCsXdxMnaPNTEeP7XcqoiGpVf8R4K4BtQWVjHYUhr/HE5ETGZ1/VhtYbiTwZhZXj1of2YStyiSXRCmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by AS1PR08MB7610.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 20:43:21 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:21 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, den@openvz.org, stefanha@redhat.com,
 alexander.ivanov@virtuozzo.com, andrey.drobyshev@virtuozzo.com
Subject: [PATCH 00/10] parallels: fix data and metadata corruptions
Date: Wed, 23 Dec 2026 22:42:53 +0200
Message-ID: <20261223204303.35939-1-andrey.drobyshev@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0045.eurprd04.prod.outlook.com
 (2603:10a6:802:2::16) To VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|AS1PR08MB7610:EE_
X-MS-PublicTrafficType: Email
client-request-id: c35d181c-d8f1-4299-812b-2ae1305b1291
request-id: d6628e14-123e-457d-71d9-08df613561b6
X-MS-Office365-Filtering-Correlation-Id: d6628e14-123e-457d-71d9-08df613561b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|376014|1800799024|366016|23010399003|18002099003|10067099003|38350700014|261009223027099003|261021123027099003|261009220027099003|261022115727099003|261022075727099003|261102123227099003|261009221727099003|261009221227099003|261009223327099003|261026121527099003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info: VcHrh2SYhjXgH0/x8KaXu/xtEI2w3NQ5ayzSSn180Bp0z6EFcPYGOdxxqgHZFQJenvQ7jpdFjT+KMrdzQaD1fx86Ef7HlFN2lSCc7Htp/9H65GgB5x0rG6XVb7p/4fQDfzFEYS6IWtUvoeP99UTgVtRdBkLq95gKal0MSdw/JwoQGhDLvF5Q3n3GiRCYTq0bXAg9q/KpN+v2plmMw7kSkif6BBAzTGK45DYXkgJMXHUvRmItoeokJCYsUASxsFhbcOZE0Bo+1OR1FSeEpm+UGNx754NpEhX3Vyn0E9/n2ZP8PQtREm0zeYUxqRsGZ5HEl9/AlthG4sdbrloPulnOAKBEn7gskQOOyrRwkIzRpxa8sCkNvGshmoaBgK69vqerovwV2Bq5c+yFNVRDfEN3tTSAQ+x0F33XKk8CqtWOSj4OXxQrP7XPhNogj5gx3ACkx7lQTXCHDX/FiLKIHY4SHgVdE58FubDGSR8DYHHszCoF10m+gVRle+PJBM7Osc1a3SPh2qOrRZSQwspvHKhQ7b68FpxEtrEpezBHA4Iz7pADP/fg2uMwuflmCZe6q20fM4wLXVMMFnLKvMRtV8tkSfah/nmgTzVZnwDQ7wD5s2uvI0Tt9Vzk1rekqATDlzCjuOUXf2PExX/hIRRYgli45u+FB7RhBya/ZXwxEjC4dEmDk2XyNJuS1GAF0H2NZaoP3gNYvtINbyo1bKf8L/hzdg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(38350700014)(261009223027099003)(261021123027099003)(261009220027099003)(261022115727099003)(261022075727099003)(261102123227099003)(261009221727099003)(261009221227099003)(261009223327099003)(261026121527099003)(261021121427099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0sZzKHa8md2MnkPYqa82t5wL9ev3WHfKs/BAFMjNJzcamqTeupgpmQs7uk4g?=
 =?us-ascii?Q?RRRb17cQMk5xfWGYoIgkgEb5qaBW04Ne3MLPV60y8LjIiptUIBABWFtam7sc?=
 =?us-ascii?Q?agF58XCIVitOsm1cDWAB/8SvXNcBppF7BGEwkp4OFXJCQ+678348TFNoLNt/?=
 =?us-ascii?Q?5pzQP8b7qd2OOVX90C5T/veuGwRdpG+aSyIOnK4poe0ki1+ccnki+edZZNIq?=
 =?us-ascii?Q?ZTOnsqeE7dO0///FlabNQkkmX5jA8TZPbvODNAYQH/Vwz+Wf3y+BZhxsncf1?=
 =?us-ascii?Q?GH/Myq1yD1eHzWAY4/3//ikHteiVkUiS20AM6UshkIHYaYC4H6hCMtsn4roO?=
 =?us-ascii?Q?oc9MoGM5dZBd8oq+XldYOE+ZOpg//Qq22OBZMCK0cHnJisEot2ctxtRZH8q/?=
 =?us-ascii?Q?4vMvZ1GVXe0Y8Pcx5bsPAa3rkn2juzbYIIYdTTeJgbseWs3ZQ3AnHnC0KjPs?=
 =?us-ascii?Q?EdZvffaKGUCkPovlXzuCruZpJ6qTXjfN9mNueQsaxikxM2Ghh6iYf5uOlKX5?=
 =?us-ascii?Q?B7M4XHBqcx0/9DG/gURkChuK6mZ0D9fo1371Ni0L27hBeL3Irkb0w6ZtSeMY?=
 =?us-ascii?Q?kMY8NIZXnSB7lG5GZ514l5gxXnFKsKxEiud8wcN61p83rdz6uG7816qa2yV1?=
 =?us-ascii?Q?AvVmMxSzhUW9wvNSTfmiOSgP5+MKUmDBOtd4KtGONXtIaT/6io5avAKgWyr2?=
 =?us-ascii?Q?YdlmBc4co9LdSKBgGy6YnhIYbsOIMowKOcLCsIsB9EmWhBIWPs5i7m00f+6D?=
 =?us-ascii?Q?yV8Osb4Dr0vofz1LKFcgyu2yVZKiOIwcKtnnRpXX2yuyEHYyUOFdoXlsuN+E?=
 =?us-ascii?Q?2UaRD0FOHV3S8Ds3yGDxwu/nHwSBQ2TE5WBWQuIkKmJO9lKs6KHizujA14PY?=
 =?us-ascii?Q?BvtYULVCbLQ2r+xz8AF1PilyzbS5gSweVNmJeNzVFt8nu4R+oZEgRr4bvYXS?=
 =?us-ascii?Q?kJL2vBTRm9MeISDRwl2PTcRrQ0fa7ypN4HZbNkTNltEcT56CoERbvt39KEsb?=
 =?us-ascii?Q?VEyRP4+Tvc37W5G+iNxni/TQaRgws6WWwbNf8K0CxnjtgnWIEc6mdrQM8/Cw?=
 =?us-ascii?Q?frKUR4wyA+PY4ykQ1ybEga9l/Agjup6Su+747Le3eWUaw9Z7yqpe2TkWVS5l?=
 =?us-ascii?Q?qVwjI+eGMVY7eT590VqbKFT6otn5sGpT9xhXd8EnDHjo9EFwzhvHlXMAFPHy?=
 =?us-ascii?Q?XJLfS7WfIJ/d9jMFyTXB07nux6FcX2EI4XSCq7EbAkrA+ooZElsFRLojafLg?=
 =?us-ascii?Q?HqtHiNyeESBS/mz7zeRG1fZPbrvHFyfzTWIwnrbBIGZEqtwn6CIFX0lph1zH?=
 =?us-ascii?Q?gWZR9XgMe2JzwMno8qymkHDlh+BubEGSWTuygz/wQIiFU4+sKr2Pw55tpRy5?=
 =?us-ascii?Q?v9RUkBJlbhdk5vzHwsJFhD0j18r8QSB+ku9NBsV2re+K2eUmebgTL0C+a1SP?=
 =?us-ascii?Q?okGzCbNWpXbM8GIZ22xojxBwgAarbvqkUum1GMMnrAHyEnQS8s1G6t7DcaRm?=
 =?us-ascii?Q?2tO4jy7V9fL2Kf+/L3OxRPZBW+IlU4guPndLNTny+o3R+4BZCT8y7JD++02I?=
 =?us-ascii?Q?WIFm8DWkyye7zBBrcnMQMHzK2HqDB7OU6Z7dVZXLCNR1EeGDlUjVv53Cacy8?=
 =?us-ascii?Q?mtcNUZcvPYGkTj1+n5LvDjSFvvvo1YgwrxDKrPO5kiD3cz5w7NxHKgWnCkVH?=
 =?us-ascii?Q?tMixX54hqgwiC42IUKdjZ3qqO94LAm8RxlZep586jjcvet41QDc/PcJMvarB?=
 =?us-ascii?Q?78wQ0wHLhYP5WAII0QYMVYsZIxfZ5sI=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6628e14-123e-457d-71d9-08df613561b6
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:21.2876 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tJgTIqP6SDzxx4eBZyzNtdnS9DMFUbI/EEXIzgDsoFXOs0yqFj8FHXgz8PyQg5aS38nb82nNg3YTH6imPQX6LdXD0k6M1G1yCe7kwi/afgQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7610
Received-SPF: pass client-ip=2a01:111:f403:c20a::7;
 envelope-from=andrey.drobyshev@virtuozzo.com;
 helo=PA4PR04CU001.outbound.protection.outlook.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bunch of parallels format bug fixes, each with a regression test.

Alexander Ivanov (2):
  parallels: mark a cleanly closed image with the closed signature
  parallels: accept a dirty bitmap with an empty L1 table

Andrey Drobyshev (8):
  parallels: zero out a reused cluster to prevent data corruption
  iotests/parallels-checks: regression tests for reused partially
    written cluster
  parallels: mark bitmaps as inconsistent on mismatching in_use magic
  iotests/parallels-checks: cover a bitmap left behind by an old writer
  parallels: refuse image open if declared BAT size is beyond EOF
  iotests/parallels-checks: add regression test for BAT beyond EOF
  parallels: report a warning when saving disabled persistent bitmap
  iotests/parallels-checks: add test case for storing disabled bitmap

 block/parallels-ext.c                         | 30 ++++---
 block/parallels.c                             | 29 ++++++-
 block/parallels.h                             |  4 +
 docs/interop/parallels.rst                    |  3 +-
 tests/qemu-iotests/tests/parallels-bitmap     | 38 +++++----
 tests/qemu-iotests/tests/parallels-bitmap.out |  7 +-
 tests/qemu-iotests/tests/parallels-checks     | 82 +++++++++++++++++++
 tests/qemu-iotests/tests/parallels-checks.out | 67 +++++++++++++++
 8 files changed, 229 insertions(+), 31 deletions(-)

-- 
2.47.1


