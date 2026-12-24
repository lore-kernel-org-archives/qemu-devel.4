Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7D4606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 14:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=proofpoint20171006 header.b=kfHL86M+;
	dkim=pass (2048-bit key, unprotected) header.d=nutanix.com header.i=@nutanix.com header.a=rsa-sha256 header.s=selector1 header.b=p8wxUetw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgkC8-0006mN-6w; Thu, 24 Dec 2026 09:53:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xgkC0-0006kI-4E; Thu, 24 Dec 2026 09:53:20 -0500
Received: from mx0a-002c1b01.pphosted.com ([148.163.151.68])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.caveayland@nutanix.com>)
 id 1xgkBw-0007p5-UJ; Thu, 24 Dec 2026 09:53:19 -0500
Received: from pps.filterd (m0127840.ppops.net [127.0.0.1])
 by mx0a-002c1b01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOD3rjU3990335; Thu, 24 Dec 2026 06:52:21 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint20171006; bh=c7bWgIy3Un5sgo239ayNnVtKCTWebGpOfDLugMMQg
 Y0=; b=kfHL86M+iMAOKrf5gNDZXqYamuxNpaJ5ju5Nukw1qDM0K6W5FtCW7c8fq
 pSLERkEUiNogbIc+NGGTI2UlCZr0jVixbOm4sRtg+/Dy5qGnrdUNU7p/1ZhhJVG5
 TxHj6U+EmUkc9CkPZZXIKNg7hgSs9XhqEMgjyOD1hDU0PGtMJyTESPEuzSiCOsiN
 F+2jKf3du6HKfIDay7zNOjIJZZL3cAIDB2wL3vCOL/PcWyi2fvLKJHk+uC8FsQqu
 GKtQuiIDSlGvYn+N6EBHxWHe8a18+L/3/9ZaHoTvPEa1sq42BasJ6L6Ylge57Q5h
 8cM7ZWZ2E6zXzUlCoCVV0RPNAwyrA==
Received: from ph8pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11022085.outbound.protection.outlook.com [40.107.209.85])
 by mx0a-002c1b01.pphosted.com (PPS) with ESMTPS id 4jqx2rckx5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 24 Dec 2026 06:52:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EasYlKSQZzdaXb/Lga2BN8ijJPUcjhpvj7P2e7z4cCpmF8mAamaNWPQlQWgmHXqd5gmu7tkIgn9xpx5OLVM+jn717a4DLtIuEuJ4EAIdvHgKKBjLglvmvAWocLtU2/gpMGt3tSleaZMxO+T74pecZhFUerSYnXx3JTVdM1FhT3Hkzx1TqXqZGryWfRv+f2a4NPvguO07E/RNL5sn877yDNxx/MyjcdAopk7UoD7vP6asqB2YLTtgGPDIewMSOsFGZbJOHK4+wn2+HmRr4KTMaKoxhRGrouRyklZXPhezPguyQEX2irxfRVNdZXVFfV1RgoR4kfUYT7U0gPefVdflfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7bWgIy3Un5sgo239ayNnVtKCTWebGpOfDLugMMQgY0=;
 b=fR+wzUEg8I0SYP3tgx9LTcuHLE6/um+nKw6e5hlW9+Zqfpe09n6nPYfgK1US+HOWYVTsX1LBVEsB1ApOq0S+vRdqUblZwsp4P+Or9aB/EeTbHC5jtGLL1TcljY4tMstgDUOLtgE47QKZBzFZ9S+c1vriMdYpUaSUQhZvOeyTYxEz6lhrcy25RAJPpOPrnQ3AO0NQRoLY4ZhFQvQF30KApVprmr3ZSdLZj3OmS0x90RtAdmmBwDbi20seFWqFn/9zwPArtZriTne1tH5XJMqFsL8iCTu4RE7zf/sTeBK1BALARhd+CNI/T73nG6bhzm67WTcq8q+Ps6/s77uerB5NPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nutanix.com; dmarc=pass action=none header.from=nutanix.com;
 dkim=pass header.d=nutanix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nutanix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c7bWgIy3Un5sgo239ayNnVtKCTWebGpOfDLugMMQgY0=;
 b=p8wxUetwgladGWcS4Woof6P/s+MxUFYNhb0o317sdC07v1TOKsGhZ62XdWW3ZJ8mS3GBakK2wxj8VBjfrBHSHC7MjISXQ3/vmDx7S5H9z9y0AzgGzNg3opyi68sCafFGN3C0pKoHiokwyT7GvLAom24Y1MrmlYixSueSo3aPTnPOvdgjCXqjBNedm8PMMogHagyRKtZahDqL4QsqzquZfUACff3qSYM/iq5Vh26x+Jp2L6YYxZWDzcRzoOle3r/wC0oZb9LYiKxJ4SXu1VNzl5RzKQN0/XGIRxHoxtUNlxrQLWKl0wpdq15nb0kReoVSCl+/LGnWuZXGn18EH/xbmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nutanix.com;
Received: from PH0PR02MB7159.namprd02.prod.outlook.com (2603:10b6:510:16::8)
 by PHXPR02MB11365.namprd02.prod.outlook.com (2603:10b6:510:3cd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 14:52:19 +0000
Received: from PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250]) by PH0PR02MB7159.namprd02.prod.outlook.com
 ([fe80::8e97:bc32:822c:b250%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 14:52:19 +0000
Message-ID: <75806155-2783-4810-acd3-235da85491f4@nutanix.com>
Date: Thu, 24 Dec 2026 14:52:08 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: Assignments to DeviceState @id considered suspicious
To: Markus Armbruster <armbru@pond.sub.org>, qemu-devel@nongnu.org
Cc: Patrick Leis <venture@google.com>, emmanuel.blot@free.fr,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>,
 Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Bernhard Beschow <shentey@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Farhan Ali <alifm@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 Cornelia Huck <cohuck@redhat.com>, Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
References: <20261222-pca954x-id-leak-v1-1-23a982a0e96b@gmail.com>
 <87zetxwuar.fsf@pond.sub.org>
Content-Language: en-US
From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
In-Reply-To: <87zetxwuar.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR05CA0007.namprd05.prod.outlook.com
 (2603:10b6:a03:74::44) To PH0PR02MB7159.namprd02.prod.outlook.com
 (2603:10b6:510:16::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR02MB7159:EE_|PHXPR02MB11365:EE_
X-MS-Office365-Filtering-Correlation-Id: caaa262c-b99d-419a-fe72-08df61cd8259
x-proofpoint-crosstenant: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|261223233116899003|23010399003|366016|1800799024|4143699003|56012099006|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: OkAjY5NNDbRosemzJ8enjgmMydYiNORUYorzVNRvju3WeXf36hEelwAl8DO6JOxpf0RjCYGoTQZUafvjFc0/mG8lz3BX7YYcmY1GMKJxmTnCLCUuvQ8OdfGEqCmVx3BSYMey0TXfJ5r+kjuzO9d3JqnX+oG/+p0xFQ5JNXUlZ8VZIwnUlu6mD4o0ZgFwT3hFjRkZVx/J8MwQYdmobwhcgHo1mplEfTXh1VUZf10VCluLLRWg0qmmykCk/C5cNkVX1CgUrq9HWYnL3dy82V5h+TE5JRMRuKcrZK3aM8Coy278DYFWUTNFS1jjf5XuNfcd0zlg/PGbMZC5DTtIfwxAewrvbLQeRUiwSHF0NSNfGKAAUIr2uABx7X6NBD/I9xSnOBa+J085WwX42fHU3LQt0q/faemTFbgEMacdo+XN59ceNYNhFMAxSzZWjexCwimilQcApSHlsmJqe3GKrDoJip7nzPsNcjzeMdCZXGK/hFLVqlADMz/KpKATIVzkYoepkyBH63hXwPvE/p3q/IdD3pc8IEr+rQBIo6Bs8c7wPui5PrDNJOLr0B/zw6pjXddG+G/bwZdkmoa/BBOceqrVX/VDCPXSv7Iz2BfzUGrU+nxxMqN6hh6UKtk7vSOlCzUKWhPxWuRJHbRIoCuDpbsvvikfpDyXpV6lafbofT/Yy/x6wmN360BmZ+m/jPzqjfdG2TEv1G+LiQUaZ6gh1/3tgGBDuovUom9SviPEfAcr14s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR02MB7159.namprd02.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(261223233116899003)(23010399003)(366016)(1800799024)(4143699003)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WEU2SnNmWUlrY3FUWXA1WTUrTG1wY0JHR3d3bXJ1ckRHU3ZrOGVmVGgrOEF3?=
 =?utf-8?B?N1FWaVA0WFRicURma2RVNEhpZjBXcHlYdGFtSDE4S0c3aVFYemtrZk95Skdt?=
 =?utf-8?B?YUFVRm9CVGFYSm9DanRxdmpOSUN5UmdNNGEvaFUxRUdhQW1sNnRRcU4zeUR3?=
 =?utf-8?B?cjRhaVFZSVZhVllHZmxwcGw4UlRSUGN0aXpRZ3V6RHFVZ0FMendpRXp4dmVk?=
 =?utf-8?B?WUs2UHFuRnB2eUxmRTQ3Tm0zYUpvd3BoZmZLcXJSeVRESERiTjUwZCtVdEdE?=
 =?utf-8?B?YXc4Tjh5ZWxSRC9QeGludDZQd00yWTR6WlVpS2lhTlZ4WXFraENvTzljYWNR?=
 =?utf-8?B?Tno1T2NkNWZOMFVMTmxxS1dBS1REMXZsUUY5L0RDZ1J1RTR4VVFaVDJEeFhp?=
 =?utf-8?B?a3RLRFZydEFSVmlRS1VWU05qdnBvMVJTa0FKaDJoWUp6TGwyWXQ5T0VvbDlt?=
 =?utf-8?B?VFVuc091a3VvRkpVaHhWMXFMdHhhbGM1cjYyd2dtbHJFK0tNMFJ1Q0NuYXhC?=
 =?utf-8?B?c0llcTJrV0JiN3RnTG5kbDZ0RW9teStGblQ0akV4VHBGcnprVjJCYmlVUEFP?=
 =?utf-8?B?SzBweVNDSXQ0ZXdRZWMzNFp4RWRsYmpmNDhScGp6Zld1UTVrM3pKSzgxcVJ5?=
 =?utf-8?B?YklENmJDMG9IZnVtNVdHbzVybk1DR2NEZDBlMWhNN2twOVpBSExxRnNyaWNh?=
 =?utf-8?B?bzJFc2xPWXNybFlyTzc5UjZGTnVjYUVGbFdrcDUzRDZjYlpuazZzL3NuQlND?=
 =?utf-8?B?eTBmb21Bb2tyM0pSNDRKUG1JRlMyRkprZDFMcXlEV2FBWjlnNTJNWEN2U1pZ?=
 =?utf-8?B?aVRFWnFpNUxwZVhnU2gwSVVYVXJzeXQ2Z3greTZKZ1djeUY2bUw1c2RaQ3k0?=
 =?utf-8?B?UWRWb0dFVVY0d3NudjhWaDlFcTNKZ1RzZEtlTUQxV01qaFNWMGhoK3JWZWZB?=
 =?utf-8?B?TC8yNXl5TmFWSi9sOHpTakJpSW1CTGhPNU5JcGd2bmNDZXpLRmY1T01YUDV2?=
 =?utf-8?B?dXVtNzM3Y1R2cmtDbDJuK29PN2xaays1YVlhVStTN1FOaklHWCsrTmRMOWU1?=
 =?utf-8?B?U0R5NFlCODZzZDhFa0wzY1h4c25sMXQyYmJJTWZzZ211SHpucDFDS3JBZ1cx?=
 =?utf-8?B?VEhMaXAxZjJxalN1eWlsS3NIRnR4TTlOMk5RNGE0bkF2RnJPVU5zcUlCRlh2?=
 =?utf-8?B?ZVJKaUFhNVE0VkhoU0UxdVplaGhJczVmT3VmLzRTYTdYV1phN3VxWXprdWpk?=
 =?utf-8?B?RUJsYUdQMDl3cGJ4eFVPRVhnK1pYSTdqSkt6TFBVYkI3dm1sUnpoU1lyQnMy?=
 =?utf-8?B?OHlldHJsMzhBWTMrMU5yblFQUkY4NDgySWR0WnZNci9qb3B6N2hiTk5UOGNO?=
 =?utf-8?B?b0gyd1FtSGVuQVlwb2grNEthblZyN21yNGNiQXNEdWdtMzNGN3hMMGdiWkkx?=
 =?utf-8?B?a2RKVGliQ2wzRjhJQkV4MUVIck9BdXpHa1VFQXFZcGs0MnVxZ1JacGlybWxh?=
 =?utf-8?B?WlA0eEQydTBFalc3cUR0d2cvZ3lKRnJaLzRjdFBZdGdGS1d6MXRsZGkyM09J?=
 =?utf-8?B?a1pBbC9EbS85bk1VWks2TnFmM1pGcFpIOTVNWk9ta0Zza2g1QXI2TGxSbXIw?=
 =?utf-8?B?YWJhT3ZMZEtuQ3lha1lWZ3o4bnpNb2RBVlVmVmtaUEVSLzVYOVVJOHFaK0dU?=
 =?utf-8?B?KzE3KzYveVRhTU1IYjdjM1lIM3lqMUFuT2EySzVidUM5RXhIbUs4K21YZHU1?=
 =?utf-8?B?T3NpcHd3TUFwQWc1bVRSTm1tdEhWbXNXYXFDbTY5NTN4WjRjUXlhZnVPSkFH?=
 =?utf-8?B?SjU3TnJ6cWZXSFhQc0x2eld4dFVLZGo4ZVFMNGpDdFRFRjUrdWxZbWU4KzVQ?=
 =?utf-8?B?aUR6SktRWEg1bUhpYm1uRzdUTXJlNzlpSlRkVWVTeDRORGZ0bHhtaEhMdSsv?=
 =?utf-8?B?RGg3WEk1M0pGTXp3a1RBd1lTVXpMeUtxSTNKK3hzRm5qNkN0aXVpVFZVRVFS?=
 =?utf-8?B?a2g1dzVvVVRFNjZQUFlYK0svYk9ZZ1MrbUxiYk43Y3JrSmtQdEFMOUZDMW9m?=
 =?utf-8?B?ZGhSZWh3bTc4My82dXV2VkRVd05WN29HdjM0RjQ2ZlNiN2Y2M2xGM0pWc1RR?=
 =?utf-8?B?ajRlWmdjSjJySDhMZGd6VXpMRW9xOVJ0LzhyWkE0RUJZWVE3NW5rOHlyYVVF?=
 =?utf-8?B?SHVxNjlVR0ZyTGpCZmhtTFhIY0M5ZEJrT1VGL0NSazdmMnNrN2E0YS9hZ1FV?=
 =?utf-8?B?RjRPTDNnQSsrT08zWnVUYTV6TU1CZS84cURWZzErcFdwUFI4R0pWa29XUmNR?=
 =?utf-8?B?R2FDZVNSd3MxblRPMXFzRFM0NDNCMUJ1VGNOZHRoSXNMRFBRRjZQWG1mY2NQ?=
 =?utf-8?Q?eYM9LY7IYnv2tL/I=3D?=
X-Exchange-RoutingPolicyChecked: LvM+vxy+k3kQvgTN3kIdt6Gv0TlHvCKYzVyKkL2u/Gu16jeF9OZMaN/G6lA43KT9bi9xlmDaR+Z3W9gH9mdOwW1n1nCjxD6Z/nZZxWUnQlzutXN3SrE9mYBn3fl6b2nCUnC49xOLYa/zAQaC52zNCE1Z6CR75xuwNKeWS5+WsOfWqWkquYX8qcOnAwaXp0pK7jAZwtIhMJNxuKWqhMtKPl10I8P/1nzIBeQ3SBikWmv18GowNRgoCCOPS0asYemSO++H+tg+eW8EeZbEhNLUZVAgcpEDLVOR1Pfj7pvUHO8rwtn5ObrlLsC0Y75wzw271yn0/hEAiGv0SmKfwDqscQ==
X-OriginatorOrg: nutanix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caaa262c-b99d-419a-fe72-08df61cd8259
X-MS-Exchange-CrossTenant-AuthSource: PH0PR02MB7159.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 14:52:19.5101 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bb047546-786f-4de1-bd75-24e5b6f79043
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VzyEPTmqHFAu3sESBT+SRScY73u73HIOiXnwKWDZxWQtFxI4pbDcl0vJzlTssvOxN/FG+9OL3j6qOL1lvPD9HUNhQ6aM/buTXpzRH7nRHQg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR02MB11365
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1OSBTYWx0ZWRfX+IVQlgIdR0QX
 nLgBF0LW1NsSa/Uyl67B1vA5uM2QOgEHzLuNgYPOepjmZ1bQIm8Yn309F4daKFgG6bARX3iZrlY
 gmx4HUsIRN/TvFlnK2o3m6YZrR2dqH8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1OSBTYWx0ZWRfX5XaacxfH6mlL
 /9naQ2bg2zXONKL4zKoVilAN40duxaygPZcjqnaz9Iz48VB8IMgExWC4cqSiVx4eoEzeVnVj/zY
 FFHvTVBr5EHWJ7qe4udyZe3EU5meQqb3qWDSTQL6k5+nIgXrCIR7KSwjaW5xjY3xTyzcBRvIXWh
 Ku3Zsf4YaclIbD9ugNoziF+vKv7lEKSIkJFSe6h7VDW8BJw7PZPHKspeb26oHddg5L3duD4c41p
 dq+cABMPL8yOAOWHGynMHalg8e0Tvr7qGn/aRtiNzGQAqV2JvZZLoPJDbmryQSusY2qzZ6MjAJ1
 tR0AzyTp/X2aXC8IE/D4v5OczVtEjGLXh0K85hVtaoVtgtmVp5G3nW7af49uXudMbcNHhHA5YRV
 PnB2LuMMpbH0DnYhhWFdB1vMSj9cQ6/W4VCeri2jyoe7TZiy2+sWB59bYYboRdwHenafHADDyKt
 HVVU2nDfOvMvRgBunPA==
X-Authority-Analysis: v=2.4 cv=BOsmP1QG c=1 sm=1 tr=0 ts=6b2d31a5 cx=c_pps
 a=eu4xXFuXQ3Ojp8lTxhUiOw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=0kUYKlekyDsA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VofLwUrZ8Iiv6rRUPXIb:22 a=_-M8LpHI31CeLmyZm6wg:22
 a=P04_VdG9WXt3RuOs_FMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: wckMHsuCI5aXV2DEy7igN00vLUdHNZyV
X-Proofpoint-GUID: wckMHsuCI5aXV2DEy7igN00vLUdHNZyV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Reason: safe
Received-SPF: pass client-ip=148.163.151.68;
 envelope-from=mark.caveayland@nutanix.com; helo=mx0a-002c1b01.pphosted.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 09:15, Markus Armbruster wrote:

> Oscar's patch removes an assignment to DeviceState member @id because it
> overwrites the user's ID, if any, and leaks it for good measure.
> 
> Silently overwriting the user's configuration is always wrong.  But even
> when there is no overwrite, there is still a name space issue: an ID set
> by the code can clash with one set by the user.  This makes any
> assignment to DeviceState ID highly suspicious.
> 
> We have quite a few of these.
> 
> Here's the one in hw/pci-bridge/pci_expander_bridge.c:
> 
>      const char *dev_name = NULL;
>      [...]
>      if (dev->qdev.id && *dev->qdev.id) {
>          dev_name = dev->qdev.id;
>      }
> 
>      ds = qdev_new(type == CXL ? TYPE_PXB_CXL_HOST : TYPE_PXB_HOST);
>      if (type == PCIE) {
>          [...]
>      } else if (type == CXL) {
>          [...]
>      } else {
>          bus = pci_root_bus_new(ds, "pxb-internal", NULL, NULL, 0, TYPE_PXB_BUS);
>          bds = qdev_new("pci-bridge");
>          bds->id = g_strdup(dev_name);
>          qdev_prop_set_uint8(bds, PCI_BRIDGE_DEV_PROP_CHASSIS_NR, pxb->bus_nr);
>          qdev_prop_set_bit(bds, PCI_BRIDGE_DEV_PROP_SHPC, false);
> 
> No leak, because bds->id is still null: @bds is freshly initialzied, and
> @id is not settable with -global.
> 
> However, this results in two devices with the same ID!  info qtree shows
> them:
> 
>      $ qemu-system-x86_64 -nodefaults -display none -S -monitor stdio -device pxb,id=DUPLICATE_ID,bus_nr=1
>      QEMU 11.2.50 monitor - type 'help' for more information
>      (qemu) info qtree
>      bus: main-system-bus
>        type System
>        dev: pxb-host, id ""
>          x-config-reg-migration-enabled = true
>          bypass-iommu = false
>          bus: pxb-internal
>            type pxb-bus
> --->      dev: pci-bridge, id "DUPLICATE_ID"
>              chassis_nr = 1 (0x1)
>              [...]
>              busnr = 1 (0x1)
>              class PCI bridge, addr 01:00.0, pci id 1b36:0001 (sub 0000:0000)
>              bus: DUPLICATE_ID
>                type PCI
>        [...]
>        dev: i440FX-pcihost, id ""
>          pci-hole64-size = 2147483648 (2 GiB)
>          below-4g-mem-size = 134217728 (128 MiB)
>          above-4g-mem-size = 0 (0 B)
>          x-pci-hole64-fix = true
>          pci-type = "i440FX"
>          x-config-reg-migration-enabled = true
>          bypass-iommu = false
>          bus: pci.0
>            type PCI
> --->      dev: pxb, id "DUPLICATE_ID"
>              bus_nr = 1 (0x1)
>              [...]
>              busnr = 0 (0x0)
>              class Host bridge, addr 00:02.0, pci id 1b36:0009 (sub 1af4:1100)
>            [...]
>        [...]
> 
> There's also a qbus with this same ID, which I don't like, but that
> isn't wrong.

I'm not convinced that we should even allow devices/buses with duplicate 
ids at all. From what I can see this is currently enforced when parsing 
the command line, as opposed to in the qdev core.

I think there is some overlap here with the idea of aliases that has 
been previously been discussed with Pierrick, Phil and Cédric: Cédric 
even went as far as posting a series for discussion, although I can't 
seem to find the link to it here.

 From previous discussions (details to be finalised), I would envisage 
it would look something like this:

- A new /alias (or /aliases) node at the root of the QOM tree.

- QOM children of /alias are QOM link properties where the name is set
   to the device id specified on the command line, and the value is the
   target device.

- Internal devices can assigned an id/alias using qdev_set_id() before
   realize. This can also allow referencing in-built devices via their
   id on the command line.

- Add an object_resolve_alias() or similar function that returns the
   target Object from the id. This can allow for alias lookups to replace
   some globals e.g. isa_pic.

Obviously this depends upon having unique device ids which is why I 
figured it was worth mentioning here :)

> Here's the one in hw/arm/virt.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Again no leak, because dev->id is still null.
> 
> However, if the user picks the same ID somehow, we again get two devices
> with the same ID:
> 
>      $ qemu-system-aarch64 -nodefaults -display none -S -M virt -monitor stdio -device edu,id=platform-bus-device
>      QEMU 11.2.50 monitor - type 'help' for more information
>      (qemu) info qtree
>      bus: main-system-bus
>        type System
> --->  dev: platform-bus-device, id "platform-bus-device"
>          gpio-out "sysbus-irq" 64
>          num_irqs = 64 (0x40)
>          mmio_size = 33554432 (0x2000000)
>          mmio ffffffffffffffff/0000000002000000
>        [...]
>        dev: gpex-pcihost, id ""
>          [...]
>          bus: pcie.0
>            type PCIE
> --->      dev: edu, id "platform-bus-device"
>              addr = 01.0
>              [...]
>            [...]
>        [...]
> 
> Another one in hw/arm/npcm8xx.c:
> 
>      for (i = 0; i < ARRAY_SIZE(s->smbus); i++) {
>          object_initialize_child(obj, "smbus[*]", &s->smbus[i],
>                                  TYPE_NPCM7XX_SMBUS);
>          DEVICE(&s->smbus[i])->id = g_strdup_printf("smbus[%d]", i);
>      }
> 
> Likewise.
> 
> And another one in hw/loongarch/virt.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another one in hw/pci-host/astro.c:
> 
>      dev = qdev_new(TYPE_ELROY_PCI_HOST_BRIDGE);
>      dev->id = g_strdup_printf("elroy%d", num);
> 
> Likewise.
> 
> And another one in hw/ppc/e500.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another one in hw/riscv/device-common.c:
> 
>      dev = qdev_new(TYPE_PLATFORM_BUS_DEVICE);
>      dev->id = g_strdup(TYPE_PLATFORM_BUS_DEVICE);
> 
> Likewise.
> 
> And another two in hw/sh4/sh7750.c:
> 
>      dev = qdev_new(TYPE_SH_SERIAL);
>      dev->id = g_strdup("sci");
>      [...]
>      dev = qdev_new(TYPE_SH_SERIAL);
>      dev->id = g_strdup("scif");
> 
> Likewise.
> 
> And another one in hw/ppc/spapr_vio.c:
> 
>      if (!dev->qdev.id) {
>          id = spapr_vio_get_dev_name(DEVICE(dev));
>          dev->qdev.id = id;
>      }
> 
> No leak, because of the guard.
> 
> And another one in hw/s390x/s390-pci-bus.c:
> 
>          if (!dev->id) {
>              /* In the case the PCI device does not define an id */
>              /* we generate one based on the PCI address         */
>              dev->id = g_strdup_printf("auto_%02x:%02x.%01x",
>                                        pci_dev_bus_num(pdev),
>                                        PCI_SLOT(pdev->devfn),
>                                        PCI_FUNC(pdev->devfn));
>          }

This one looks odd...

> Likewise.
> 
> And another one in hw/riscv/riscv-iommu-pci.c:
> 
>      /* Set device id for trace / debug */
>      DEVICE(iommu)->id = g_strdup_printf("%02x:%02x.%01x",
>          pci_dev_bus_num(dev), PCI_SLOT(dev->devfn), PCI_FUNC(dev->devfn));

and also this one. It feels like something is either logging or 
generating a trace event which displays id to identify the device, which 
probably isn't right - possibly it should be using a bus-related path or 
QOM path instead?

> I think s->iommu.parent_obj.id is still null here, so no leak, only name
> space intrusion.
> 
> Thoughts?


ATB,

Mark.


