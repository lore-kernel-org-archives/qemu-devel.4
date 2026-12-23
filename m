Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A36B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=oILvNoiG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPAW-0003ut-SK; Wed, 23 Dec 2026 11:26:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xgPA3-0003sA-AF; Wed, 23 Dec 2026 11:26:00 -0500
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xgP9z-00082T-9R; Wed, 23 Dec 2026 11:25:53 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jj96IhnwMLHHCEr32DfENX+79ATAcXwhHRWu4ZBXagunW4wtiarB3m/QJEEqHvYMN4631wWkgb07z/Ca51YkOuO/KxV4yV+EJFiA7as04Zq6Tlelzoz8XaqGTTghLeYfJ+X4hskbVyf8IuiCDUub5J2XSZzUXE38PUZyczBDNZC0q/MSb/rglii6CFHiSFq4PfZpAPWTGWHDQ3jBQRskBfQq+PbmrWf+9CACLvOZmpBRHllA10IgMqO4sAHIMBnd/gzfJxzO+i4/bSIFudNLUK8UnzNNRO07zgI4oA0tGyHcNq9Pub0ajb9aQ3CLUM9kMM35bAjxhL1HHBtSQBEP7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xH8rFeMRZuPsvH27m6AUcGagHbIDz5Y8KEp0BRaszKk=;
 b=UAOImFL4Ik62Oj+TAHHwJc55PjdNBi97m8qGv/rUHAmBWyWOl1wXaj3d1PGJJJCL9fyGxkYJin2Oeydf6rfAYID68NWa+/6BgqXqoHgaePX7M/KJTiIeZWFN56vlm8njQtDQLQLGPh+pgxFLB75wZ2XD8ivImOz6qTWKqzhLZVFuRBjDbv1AcuPq5BylFiOnApLyi22qrWwJbZWzW+P5ZZGljk7LsTQy/Sk+ro7DYRFqm0qPlauOU2UssRAtsV19NtbIUsmYS4bRnI1zzikmqx+bUuG/Q8uPqrf239L4SSzKRNXtE8VBf2p2Cogo8esIT6wNAHk5hmKqroHaShjp6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xH8rFeMRZuPsvH27m6AUcGagHbIDz5Y8KEp0BRaszKk=;
 b=oILvNoiGnkCpMgkMoX0HG2Ycc/z0DFIMdTNX69XyVVOrQqUia9nuoyvfCWRjIbFg+exz/FgbiDL6D05yUpJjQRsWfG1MbORy9NsBlG25xpKWkOFR+xEzu0kSnpfjTCyT3n1X9Ttr/eHBiAiS7yf0n8Rms3wC4I8v8aaFdaYOix/nbCNzqnE+7/EG4Zz5Fa5znHMwAsJ4uipMXqYXhkBJfd6RPL0i3N04ndZ2RbvfXUn8bTXNj7fepqGm8xVawrsHiVh8WrfJojTyMxAj8zgukHn5/tSWkuDsSXPxTVQPtZYDeoD4SHybwFFh+z7q9Ik8AgvFtjvvYxRbgN+xTkiTXw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by DU0PR08MB9129.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 16:25:43 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 16:25:43 +0000
Message-ID: <7a4a1608-fc64-4c88-915b-5179b4750be5@virtuozzo.com>
Date: Wed, 23 Dec 2026 17:25:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ahci: Check Bus Master before starting DMA/FIS engines
To: Abhisek Panda <abhisek.panda1@nutanix.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-block@nongnu.org" <qemu-block@nongnu.org>,
 "den@openvz.org" <den@openvz.org>, "jsnow@redhat.com" <jsnow@redhat.com>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: andychiu <andychiu@synology.com>, "Michael S . Tsirkin" <mst@redhat.com>
References: <20261103053422.615686-1-abhisek.panda1@nutanix.com>
 <736CBD4E-62BD-42E5-866F-9BC93CF7BB4F@nutanix.com>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <736CBD4E-62BD-42E5-866F-9BC93CF7BB4F@nutanix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0006.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34f::13) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|DU0PR08MB9129:EE_
X-MS-PublicTrafficType: Email
client-request-id: 876d2450-9064-4dd5-b1f3-6b2108995fe9
request-id: e068962e-237c-422c-c2a8-08df61116464
X-MS-Office365-Filtering-Correlation-Id: e068962e-237c-422c-c2a8-08df61116464
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|10070799003|366016|1800799024|261021123027099003|261021121427099003|10067099003|261009223027099003|261028144727099003|4143699003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261026121527099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: sNI4wU33H19eU1xSbe3vf6/kBk5frZfdLP/PAv6gIU2Hqu2X+sLjHw/YlxU0lOOY3GUE0Fi0bMg2e7lDRkmk4/e34TTgxPa8TXfBumvRzXTVN26StQ9adkCXy5U9hHjdLorveSbovqaIEUv/8zvTLh8oFPzRIyJhfkl0s/T7yT3rLNxeEqoTlGfH05qduSsYo1BZcO8Jz4i0vJUs7LhX4pHKngBSvysTsN+p0FS9R42Jsmw+ZAWBiEFBHH96d49iFkAy72YOmbfQEGPI/exd5psSkSi4xRkp7iDBLMdIAogvTQKxvc0KC397TOKZgTJr+5XHgfGroNfAw0ODpL9h5ZFgxcIzne5xfgmT9NEnScARV0rs8CMdgYQ6W6tnnQLgg/jx0usb5R5APhLs5LFGkFSd9miHPM7+mvh9iQTaFMM2r3chiJAm2Qw51/robhtLn/iEWrDWfDeGXpcixLos65QMqinnlciDf4i0NBBmJ1vdOy1JOZZ6Ch0uf6gsoZ6xo7aKBGXphXxMgGUP0gWyCOFzKsn1ssA7nfT1z0CaCnvMTKJ+XSWFv/Koa/VSXVgqtKvZnX/ynqeh/f0OvrPTk50F0CnAdqKZ3twROGi4MLF8phWl7rlgQf9CkPfpEiTD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(10070799003)(366016)(1800799024)(261021123027099003)(261021121427099003)(10067099003)(261009223027099003)(261028144727099003)(4143699003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261026121527099003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T3JXazlaMlZKdERvMm5oQ3BsbkRHcGtpdVpQTHZpdGx6eW1DRVdVbGtENjBZ?=
 =?utf-8?B?c2FOb1JycmprVEpEcFVvbTJ5bkF2TjlOblhyNm1SMFpwSTlwcXMrdFhlN2tS?=
 =?utf-8?B?Y3RFRldnVWtIY25LeUY5Z0gyZUdoOXcwSHI4SXBGdmdIalI0bXdJazhBdU1o?=
 =?utf-8?B?N1dsRjkyWEhZa0g3Nys5Um5LMEhKV1ZrbEx3ZFQzTkZIaXRJWE1oUnVLUWVL?=
 =?utf-8?B?R1JPUHhqVDdvaWg1SlllVkNabjdld0hhWFhUdmtiSXhVNGhlQmhTWi9jbEVo?=
 =?utf-8?B?ZjVQT0JJcXFJT0podGcrQjFVUlRzUkxFNU9nTllwcUJaNnYvZHFWaVdwZGJo?=
 =?utf-8?B?b2hwdFJJd3pIT3psUkNsdTJYVzFMUk02QUJXQ2swVlRSbnhCZ1BaT1hhaUxM?=
 =?utf-8?B?TmlVcGFoQ2g2WjJ5MUhRL2JLOXlqSzgwc09OSXQvL3VESld6L2o5RTZSeFU0?=
 =?utf-8?B?NkpMZ3N2WlRiQlc2U1djRmtFcWQrYkowZDNIaDZNbWhnY2Q2REQ4VnloSkhr?=
 =?utf-8?B?V2lvSzFONGRCYnBFZlZucjhra2J4UWtlcyttMXROK2FtMXkvc2tzRm1Fa2py?=
 =?utf-8?B?VzA5M1VLL1lKMmVZQ3BNWmgwN3NyVFk5UkxQanpSM0U5LzJSSFNZd0FqaldL?=
 =?utf-8?B?bGlKei93U0ZsYzdTbDByRExPclZVTlRJQ0plbHJIbzdPQmcxYTVFa2JxVG1i?=
 =?utf-8?B?Uk95cXZQUjh4b21IVitacGpCNGFuc0VvcmdKUElRbk53UjErZW5hM1Q5eHRp?=
 =?utf-8?B?a3p0S0t4Z0pGK1BXcXZWRlQ4MXNsbGw3S2VRc3UxdDdkZDFSNGVkVXZnSjNM?=
 =?utf-8?B?eVRxeTRSSkdUZWREcVR5a29rM0Myb1BVaSsxVGVZWGVZMFI0bWpocjFKS0p4?=
 =?utf-8?B?ZDU1cW1nWVlTVzJVT0RwRitYTGtYMW5IWlNWaDBxZHNFUFlPaXhCd0h3ZlNa?=
 =?utf-8?B?cG9tdnp1OFUydWtKekpPZytVNHhSdFlwM0hzSXB5M1pXM1poK2VxRk5la2RI?=
 =?utf-8?B?L0tHNWt6dlhQMkw5OUExUnlaMzBsUG9EcURnUzcxZEpEZzdrYnJyK1JDVXBs?=
 =?utf-8?B?MGJsbnoyQlZIUGNhVHFIbGk0NDNHWmhMdGlDYUJ1djdkL2t2U1R5a1JqR0Ez?=
 =?utf-8?B?VlZyejBISGVTdXg0Q3FGREJ6OVFtdGlqemNTOGpRL2RvNG9hZ3dRZEw2WFFO?=
 =?utf-8?B?WHM3Z3poTkRWdHVTeTJXekVVdnBvN2pIWUJwb3I1OTBsb0o4cjRGOGRDRHp3?=
 =?utf-8?B?TUFYMjM5VEw2dnFNMDRWVktOMUFiSzN6Qks3U3FTeVFUMmhzV1JVcUxka3dE?=
 =?utf-8?B?a2d0KzRwT3JTTVVVcDVNeHBLczJxeTFaMW85Zm9tVnlXbEhKdktlalVQZzNV?=
 =?utf-8?B?RWRTOU1RM0xGRnVWejg0R2NXVmV4OUJ5OGNUaWlHYWJnV0psTU9EQ1BIRys5?=
 =?utf-8?B?ZUdzTUZMRXpraXp3UFd0d1BZTHRKcTQwN2h4Uk51WUlFbmZTRG1SSGNDeW5H?=
 =?utf-8?B?MWtTZ0E5RTFDY2Fib0VSeklhNk1CSmoybTNJd24vbHF4WEs2SjAxZElZYlo0?=
 =?utf-8?B?cnhNazVQS3RLS3dCVzFGT05nbm85TFl1UnJBTmdHQnZTY3dCUFMrcllYWkhR?=
 =?utf-8?B?TVZONWs5SjAwTTBRV2F5S255M1hnWlNHOGk3aE12UVdtZEhlb1BlSVpObWVx?=
 =?utf-8?B?VHZQRG5DWFFEMkFub0cycDhFMGNuR3Z2Y1A1MFVmSldaMnBZNkhFc1grczE2?=
 =?utf-8?B?RUNsN0tvTXdvOXJUUkhGTjNOcjhRNk9TeWYvRFY5cFIwOG5NengvclF4UUdF?=
 =?utf-8?B?bW1lRFZnSFNyZ1Nvek1Pay9QdTNoSFMydGQ0OVJtYVUvUWExV1k4RGkyd2ho?=
 =?utf-8?B?Z2N6ekpEc0F3YXAxK0NKb3VRYnAyWHllcHBkbVlydllqL09uNWtTL3RYc05N?=
 =?utf-8?B?MWJybG4yT21MZlZ2V2RQUWVSWTFIeStKMnMxeTNrd1Z2TTd6RkRxazQxWXdm?=
 =?utf-8?B?bkVWcWpac2RFaDFHQlhuditwY25uQnFpN2JpMUZvbWZtSXBMZ0tkekRCaE9s?=
 =?utf-8?B?QXZzaEY3L2xpanVZZm45SVo1ZzM3OVUxUFBUWXc0Z24rbVdNK1hkTFpYcnZ6?=
 =?utf-8?B?ZVRXa3FmdTJhMm1WL3N6OENCZ3QrbElUYk1ja2swUGFhQTlqamxNcERzbDA4?=
 =?utf-8?B?K3BJM2FjbnM4bmNyK2JIQWtQZFdiaWtGMkZUVjd5QTgzY3V3dGtaM1hkMGNa?=
 =?utf-8?B?UFFPNU92M0Roc2RDYUhZcG1pbXB0VXdTU3I2eGlyZERUaFFKZG5SMVBucFRk?=
 =?utf-8?B?QWZwNzVaMGpFTmJxUXF1TkpHNEdiUW5LV21oRTYwUG9HWWJoV2RHNnJnbUdL?=
 =?utf-8?Q?+vAeZ3eSOGgpV3DJzJUqtXiKJdLHf2drIY9qVroI6hDSP?=
X-MS-Exchange-AntiSpam-MessageData-1: 0YbcZK7cKIXYDg==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e068962e-237c-422c-c2a8-08df61116464
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:25:43.7699 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lFDbiqzDq0crsVDH4V1m4Yrtp/VBo/eESqPS6jQ4LrCXvr7kEjD21U0DqaL1OVy/JAdJdIqGyZmz2JQKa15AuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9129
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

On 12/21/26 06:27, Abhisek Panda wrote:
>> On 3 Nov 2026, at 11:04 AM, Abhisek Panda <abhisek.panda1@nutanix.com> wrote:
>>
>> When a Windows guest puts an idle SATA drive into standby, it disables
>> PCI bus mastering on the AHCI controller but fails to clear the port
>> engine bits in the port command register. During post-migration
>> handling, QEMU's ahci_state_post_load function checks only these port
>> engine bits to determine whether to start the engines and map the FIS
>> receive buffer and Command List buffer.
>>
>> Because PCI bus mastering is disabled, DMA access to guest memory is
>> blocked. The consequences of this allocation depend on the bounce
>> buffer budget introduced in commit 637b0aa139 ("softmmu: Support
>> concurrent bounce buffers"), where each PCI device receives a 4 KiB
>> bounce buffer limit:
>>
>> 1. Silent Guest Memory Corruption (Budget Not Exceeded):
>>   To start the engine, QEMU allocates 1024 bytes for the command list
>>   and 256 bytes for the FIS receive buffer (1280 bytes total). With
>>   one or two active drives, mapping requests succeed by allocating
>>   private, zero-filled bounce buffers, allowing migration to
>>   complete cleanly. However, when the guest later resumes the drive
>>   and stops the port engines, unmapping writes those buffers
>>   back to the guest memory regions referenced by PxCLB and PxFB
>>   with zeroes. This leads to silent guest memory corruption.
>>
>> 2. Migration Failure (Budget Exceeded):
>>   When enough ports are active the 4 KiB bounce buffer budget is
>>   exceeded. The mapping call fails (e.g., "bad FIS receive
>>   buffer address") and the destination QEMU aborts migration.
>>
>> To resolve this issue, skip port engine startup in
>> ahci_state_post_load() if PCI bus mastering is disabled. When Windows
>> 10 re-enables bus mastering to access the idle drive, traces
>> show that it explicitly restores the state: it sets the Bus Master bit,
>> rewrites PxCLB and PxFB, toggles PxCMD to restart the engine, and issues
>> a COMRESET. Windows 7 does not hit this path because it does not disable
>> bus mastering during standby.
>>
>> Reported-by: andychiu <andychiu@synology.com>
>> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
>> Suggested-by: John Snow <jsnow@redhat.com>
>> Link: https://lists.gnu.org/archive/html/qemu-devel/2019-09/msg01544.html
>> Signed-off-by: Abhisek Panda <abhisek.panda1@nutanix.com>
>> Tested-by: Denis V. Lunev <den@openvz.org>
>> Reviewed-by: Denis V. Lunev <den@openvz.org>
>> ---
>> hw/ide/ahci.c         | 17 ++++++++++++++---
>> hw/ide/ich.c          |  8 ++++++++
>> include/hw/ide/ahci.h |  1 +
>> 3 files changed, 23 insertions(+), 3 deletions(-)
>>
>> diff --git a/hw/ide/ahci.c b/hw/ide/ahci.c
>> index 86f6297dc9..5f842eff13 100644
>> --- a/hw/ide/ahci.c
>> +++ b/hw/ide/ahci.c
>> @@ -172,6 +172,11 @@ static uint32_t ahci_port_read(AHCIState *s, int port, int offset)
>>     return val;
>> }
>>
>> +static inline int ahci_bus_master_enabled(AHCIState *s)
>> +{
>> +    return !s->bus_master_enabled || s->bus_master_enabled(s);
>> +}
>> +
>> static void ahci_check_irq(AHCIState *s)
>> {
>>     int i;
>> @@ -1625,6 +1630,8 @@ static const IDEDMAOps ahci_dma_ops = {
>>
>> void ahci_init(AHCIState *s, DeviceState *qdev)
>> {
>> +    s->bus_master_enabled = NULL;
>> +
>>     /* XXX BAR size should be 1k, but that breaks, so bump it to 4k for now */
>>     memory_region_init_io(&s->mem, OBJECT(qdev), &ahci_mem_ops, s,
>>                           "ahci", AHCI_MEM_BAR_SIZE);
>> @@ -1792,10 +1799,14 @@ static int ahci_state_post_load(void *opaque, int version_id)
>>             return -1;
>>         }
>>
>> -        /* After a migrate, the DMA/FIS engines are "off" and
>> -         * need to be conditionally restarted */
>> +        /*
>> +         * After a migrate, the DMA/FIS engines are "off" and need to be
>> +         * conditionally restarted. If PCI bus mastering is disabled, leave
>> +         * the engines stopped because DMA is inactive.
>> +         */
>>         pr->cmd &= ~(PORT_CMD_LIST_ON | PORT_CMD_FIS_ON);
>> -        if (ahci_cond_start_engines(ad) != 0) {
>> +        if (ahci_bus_master_enabled(s) &&
>> +            ahci_cond_start_engines(ad) != 0) {
>>             return -1;
>>         }
>>
>> diff --git a/hw/ide/ich.c b/hw/ide/ich.c
>> index b00987f08d..44fd84d04c 100644
>> --- a/hw/ide/ich.c
>> +++ b/hw/ide/ich.c
>> @@ -110,6 +110,13 @@ static void pci_ich9_reset(DeviceState *dev)
>>     ahci_reset(&d->ahci);
>> }
>>
>> +static bool pci_ich9_ahci_bus_master_enabled(AHCIState *s)
>> +{
>> +    AHCIPCIState *d = container_of(s, AHCIPCIState, ahci);
>> +
>> +    return PCI_DEVICE(d)->is_master;
>> +}
>> +
>> static void pci_ich9_ahci_init(Object *obj)
>> {
>>     AHCIPCIState *d = ICH9_AHCI(obj);
>> @@ -117,6 +124,7 @@ static void pci_ich9_ahci_init(Object *obj)
>>     qemu_init_irq_child(obj, "update-irq", &d->irq,
>>                         pci_ich9_ahci_update_irq, d, 0);
>>     ahci_init(&d->ahci, DEVICE(obj));
>> +    d->ahci.bus_master_enabled = pci_ich9_ahci_bus_master_enabled;
>>     d->ahci.irq = &d->irq;
>> }
>>
>> diff --git a/include/hw/ide/ahci.h b/include/hw/ide/ahci.h
>> index cd07b87811..434a6457b5 100644
>> --- a/include/hw/ide/ahci.h
>> +++ b/include/hw/ide/ahci.h
>> @@ -46,6 +46,7 @@ typedef struct AHCIState {
>>     uint32_t ports;
>>     qemu_irq irq;
>>     AddressSpace *as;
>> +    bool (*bus_master_enabled)(struct AHCIState *s);
>> } AHCIState;
>>
>>
>> -- 
>> 2.43.7
>>
> Hi,
>
> Just a gentle ping on this v3 patch. Since it has received
> Reviewed-by and Tested-by tags, please let me know if
> there is anything else needed from my side to get it
> queued for a pull request.
>
> Thanks and warm regards
> Abhisek Panda
thanks. doing this now.

Den

