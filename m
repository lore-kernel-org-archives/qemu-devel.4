Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25524606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=DV+CUU+i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgTBX-00025b-0b; Wed, 23 Dec 2026 15:43:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBL-0001zQ-Q9; Wed, 23 Dec 2026 15:43:32 -0500
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrey.drobyshev@virtuozzo.com>)
 id 1xgTBK-0003Tp-6C; Wed, 23 Dec 2026 15:43:31 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tms63S2oQTM/3/YCdLsKOrOlwcTiwffUlYn5sNnsK8ZJHpJjgln1Ze5LBQfvV+8UTLsXA2PvaUKWjqTCrlSxlwA5XUkjHORnYm0b398kTXDHepeywi/y83fzSWH8IirvhROU95O7YzH34jT7tjwabgjXd3sVBa10M9x/b6BwRD9/Oy4nFYYa2ewOATqh07mA8EuA4KXv2EuEW53kWd5IkmUWo6POphvfdr+IEDCrTh2yx5+k7VOZEnPpKX0obZ863ho0QLg0LUCBwL60kYwbj39uvGcMhT53gIuzlF4x0WvqfJhWxWx6XZ/yCKrgQG+l59kXqURtAcfWgsX4fLKA0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmlPeRBDqAIz6TlcxlsaEiJGJQOUKxMfWbn7muRMzDs=;
 b=AbrYSrf6Ksdc37EHoZGz9+oKtqeBwa6tZL2MZOOw7FZ8XyT+JvXihSyk6d2zQqFaHI+T+ev+OYQNvUKZHjUoFSH/80s4CWgzrk2014Q0+y7kMMOoB2JakKkTkktgdrETKoaohXk8ZDtRVOQN4Veexzdv3PWDqhlJBSKzq0BnLGZGV6nGWUUHLQx0YWuCq9jOmzpsLcx+XMEiOPnyw4I7XdG0m25g7Fe5d84+1W8NbgXjS5jPrrVX0LBVEIT18ByDZAoDA9jRGyXGOhCeM4q4Nb80rgL+3j5ZCOAzRByaKnuXSCYk5IxZ82tQlMyQWmy8yOVpQJUPJnUOPW8nr9p86A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tmlPeRBDqAIz6TlcxlsaEiJGJQOUKxMfWbn7muRMzDs=;
 b=DV+CUU+icTUYy2bms7P62dfCrnueTyQrHzIv7Q3SlvpBa3yIIMmWqJFwuUnUF4u6ri0XUSwVetHzHFVXDfZLEI1h03wtofO4cnrpBTk8kZiSYzdQ8xTmGtOdEQQGY5ElzH2wx6SbzGPi8olPK0VHesnkyxAjAXYzWtOPNLZQTO09qko7zflBeHpM6N7K62sv0+2HqurITHXWMJqcDUjS18oRG4iJBFOyhf63kG+DPk2kjGzWIW3xpzKv44VJtZFHrZ/bTLQ1igZmfYJj1jl6RM7pFn2axX4r4lEl7HL6ajlbaXuKtrxgHVnZAem+bYEnT5XG0M7e1Dn6+QWfckd0AQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12) by GV1PR08MB139180.eurprd08.prod.outlook.com with
 HTTP via P2P; Wed, 23 Dec 2026 20:43:26 +0000
Received: from VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8]) by VI0PR08MB10656.eurprd08.prod.outlook.com
 ([fe80::4e37:b189:ddcd:3dd8%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 20:43:26 +0000
From: Andrey Drobyshev <andrey.drobyshev@virtuozzo.com>
To: qemu-block@nongnu.org
Cc: qemu-devel@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 eblake@redhat.com, vsementsov@yandex-team.ru, peterx@redhat.com,
 farosas@suse.de, andrey.drobyshev@virtuozzo.com, den@openvz.org
Subject: [PATCH 0/3] block: fix block nodes inactivation order
Date: Wed, 23 Dec 2026 22:43:14 +0200
Message-ID: <20261223204317.36139-1-andrey.drobyshev@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0136.eurprd04.prod.outlook.com
 (2603:10a6:803:f0::34) To VI0PR08MB10656.eurprd08.prod.outlook.com
 (2603:10a6:800:20a::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI0PR08MB10656:EE_|GV1PR08MB139180:EE_
X-MS-PublicTrafficType: Email
client-request-id: afdb72b9-ba0e-4c8d-85d0-c16c96aa854d
request-id: a4c00593-ab9e-4cca-2e8c-08df613563f5
X-MS-Office365-Filtering-Correlation-Id: a4c00593-ab9e-4cca-2e8c-08df613563f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|18002099003|38350700014|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: 5kNrD0wO5k+2BSr3KjQknUWzI8q5NVftguACWUXEVLNZ3xn0aynOMhRBn8xxjepbrFA7yrtviHeUwevaIIM+cZU6yXrhN3uuOORCiZWpIPBMOoc0RzrI3ge+E+UVWhfVPt1HdfXdV++olzteODPIjs+yCO4t8kMb1Q+vwu4kxRkPRWUARfFjdYS8qzXNGGZ22OxNrbjBfKHN7+ujbWdijne+zclFXfTcfKpIaztPfrGJuR1LM//YzXExe2Rnw0vL4Sm4WACo8yDZwt3yL/CgjdBSefbzi9+4sIqHdG23ODQKJsTt0KwzleuWlTbLzco0GASE+Fdmfi/zFJ/lj/zUTe9ynsvi1AI3xY37u8JpUQHG49i6Nn9/VDTdzs4FvlI0jLKg8WmY43TzwnZrSP6ZJPSiPHStQQoM8C+WC5FyuCNdMph2h5vuX8HYdFudUczh2US8bA3muOUJY4rzd/X9Ynn2p7KSJN1lZdAJIBye2sAjtb5EkqWKJI4GnD/RIW/Snr6M5MDUEXsHV6VhT2AEbrUVSYbyYNuD2RZj/opPpr83aCiTxLWXB5JQtMtedpFelHk345hRRRR5uyTKyfA3FzHJM1lhVQOKFuNp52L4LiLX/Qflqe9gE62kASwPQT9b+7DrDtHVnN+0Rt0VPZIA3tUhXvXjJ45y+CBW9nEjvtSkDqYNTQmsHcM2oPk6IRpdx1g2svJupqZ24NzeppTTOVnL9NB/QPcLvtN5EsUWUq0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(18002099003)(38350700014)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EQhwBFpYU/2TkeQ6zIJtkgAG3GB1kt0Uzy/XQp0W2LeYCtxanDKFeN55QVL4?=
 =?us-ascii?Q?X9UIjDZDkZvo3vP+6cwE4dg777kPIFYla7UBsP+yE3b0KrLeX/O12S9ZTbII?=
 =?us-ascii?Q?mPhyBQTZbwOv0IQFQtog81PtqMr0/L1ZmRpZOc7TL1m9wvjsB1Ahwo1COKQW?=
 =?us-ascii?Q?GDDnr4dtYCdlxMHgcbCfEZILHNacHG1uanjaSv4v3Q2P0OHPxY3Je0d051bA?=
 =?us-ascii?Q?K3FPsqH6GjCOMogiJp3jLgka8z5UYOFFF5lSYIP9YycRaChYNQpFYkMFQgeM?=
 =?us-ascii?Q?FnG1ZGj/80QjLXYAUPfqNCz2fbg7cU15MYrywZS9/vlDl9zkQR+UPEetPnq+?=
 =?us-ascii?Q?9I4daXeIN/LnPFNGKUtNnQLLYm+/B5qq5HvxFimorUM4adDC1oB04bxaAgCB?=
 =?us-ascii?Q?aF8Hvc2suNyqw2s7GCm6XmA8ogRg1tuhgXAllCx6HhH6j0ksV+F7Dxu9FPOv?=
 =?us-ascii?Q?o2RB5iZ34YZKrkzO+MnDvgg6+O7XVQk6ExeFS/VSAxrDIQdly6bBmsaDfO/Q?=
 =?us-ascii?Q?eiNb9kRyQmGDzGPjgw2n7XqzpXWfTBjLcLU6y/z0+djK0SEIURTWtTKKg4YC?=
 =?us-ascii?Q?21KeNgLwodb7Mjo3HZdqWBZglOBy8SC51wq/nCeqRXttwa6nIz2+evcDjygx?=
 =?us-ascii?Q?78lv0inQq4SifVC34WZxvtlxGT8wIKQo71+G7qhG77p2POxsEoDtqKfGDyIa?=
 =?us-ascii?Q?7Xmsbh09H5foBRbrtCnRFNn+xfDtrENXTczywczTA9r8R48J+Wq4irxp+7y1?=
 =?us-ascii?Q?EtaBuO4ft3RzcHb+aFB8tHsWSj4+55PPqPV6ybT/aMHDJ/03sne2JavjeN0d?=
 =?us-ascii?Q?pT1q5X798z/Jnc0tmw1BgORR/oI8N7BzAZELPv23L+R7MwvNLk1c0tq+zvX/?=
 =?us-ascii?Q?qFwl8JSnynButSIDxEDLleARyCObPeaHUBENsuBjYHPNl3YTkTzbPgCzj/Nt?=
 =?us-ascii?Q?cunnpG8dm6fpN6DaSG81DcOmR8G1ZMue1u9B0AHTOhdcUSKFx4hayFGGsZfz?=
 =?us-ascii?Q?FEyrPfIVBhxUEj+PdHpeVlGZZUorK1O3s0JFWebXlOU+VfOpyXLkQ1aI9ZLC?=
 =?us-ascii?Q?FjO6FlnUETOx3V0G+HxVbEx2DnsVPJu1SwQ8dHwKLzmioKL02pmKRwwTPmrU?=
 =?us-ascii?Q?sow8jA9WTbU5UH0pLIFRFt4uWObVHa34o+AyGQ1gaW2fgg337k0sQdIrqufZ?=
 =?us-ascii?Q?N6Fw0DaSs4rCXJL488TbU7wbVAZz/P/ZRPV2q7EeuPT7q+Oy7D7ZB13nc5z9?=
 =?us-ascii?Q?Wb5wVIIefthQFGqN88CXKlTR0QBi0Dqsn0P1sUQVGlN6tJP64OsF+rbLXdkN?=
 =?us-ascii?Q?zPlFFrxbpMFd3rrlY0KdWUW1xPEdeV0y0xERbsY/0JGZ7L/2uFnv1A6u8CGl?=
 =?us-ascii?Q?DLDdZhKMGFcJAVqC0CyAJJY00+gIvAbw4zWJeHTEz8pInEvG1ZXp7ikFBksD?=
 =?us-ascii?Q?0iqhrK4AM5wsTZ+v0+sD4/zu1MulD4F8PyYefPd6EgZxY4PsC9+Ayb5fA38m?=
 =?us-ascii?Q?hmPkedB3Hi3GkEJH8/3MYp1bJgqa0pI3oenHWqxlPEnPMdN3MBA2z8Djw/oS?=
 =?us-ascii?Q?PVCWpWo18hTPg0qVq0UJUF0k/mvlg9pYDsBe3lC4ZfUBO2xeJAbX4rtmxSKI?=
 =?us-ascii?Q?Kf4/MiPxes17uTzTS71E4+Tzd5dvPQk4VkD1Ytl4WTALdi9Ix7twwbGHft6/?=
 =?us-ascii?Q?jkxQStn2rwOnV9NyUpPrNLHkhTomoJ0Uf9Qijt9q5s2gZIB6QkeZ8qvLmdUo?=
 =?us-ascii?Q?BDuiiG1UM4iLccgI8iyjUdSggbukp5E=3D?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c00593-ab9e-4cca-2e8c-08df613563f5
X-MS-Exchange-CrossTenant-AuthSource: VI0PR08MB10656.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:43:25.0050 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ah6Qa677Yl2sFyBsxqIy67mqkgGWUbs5J9lGleFmYC56wnbgYYhjVi4D//xUdlL7E7WC+WgJBjjrVQONF1t5QIu6r+xx7F0FhqPHkxql3EM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB139180
Received-SPF: pass client-ip=2a01:111:f403:c200::5;
 envelope-from=andrey.drobyshev@virtuozzo.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These bugs were found when fixing parallels block driver, but turned out
to be generic code.

The 1st overflow bug has a clear reproducer, but I haven't included it into
iotests as it required lots of disk space (at least 1GB of Format Extension
cluster, in practice close to 3GB).

The most interesting is the 2nd patch which flips inactivation order of
block node and its parents, along with a regression test.

Andrey Drobyshev (3):
  dirty-bitmap: fix multiplication overflow in serialization coverage
  block: inactivate the driver only after its parents agreed
  iotests/165: check that bitmap doesn't disappear on failed
    inactivation

 block.c                    | 30 ++++++++++++++++++++----------
 block/dirty-bitmap.c       |  8 +++++++-
 tests/qemu-iotests/165     | 30 ++++++++++++++++++++++++++++++
 tests/qemu-iotests/165.out |  4 ++--
 4 files changed, 59 insertions(+), 13 deletions(-)

-- 
2.47.1


