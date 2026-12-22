Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D643606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=R2VQG79p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvZ4-0004Gm-Bk; Tue, 22 Dec 2026 03:49:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xfvZ2-0004GJ-8S
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:49:44 -0500
Received: from mail-westusazlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xfvZ0-000840-Sb
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:49:44 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dRMV4nSo+8oWrk81axVDw8iJGgBBPpfCG/8qTkteDWr+fQIYEfy1Cavb44vGV5/B4QAfhmrl7/aCSHdOx9agawjTqwdJM1IEepOzhwMHrXfVRRkFO+EO9AAr8weJtF/GZnGoTF51OmQq12127iPCzKlm/mh663EUmDMOz+xjoATGLGUYw1qnxREiiw2/9FG9PEDcy1tNpfNS2BLhrecDrpP1TxzZUV3+XBTGyb4Q1k62krUEUvFdnntoiR4Rg57w89bohvj1QSErPSZbP5MYXFQH7NUv1dO9khSvCU84/SZzVey8D2FowIlk3PCK3ZGJsdLTgB62GeE6hmqKKv3EIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hgcA8vFSfH1hKRV+RFWsFE/K5z7w4mitdP/+3y/QSgU=;
 b=Uli8Msi7rDey5YarvyR5TPusZbBjhOFx9MIoG1DNvARQNdSafsqTqPDRxSYcfSPK+wygee2/paWD49GqWupwquLztvbDEWLZ5B1JCv6GkrJy7FFCPYqntvYMSJ5Y8fSzLec6z2Mo3+w8HL4YjDVHnzXgJlvi2CoPhZt+C2834s7EQa+hQBjot4HpFwSpCunwdtntpyAEIe2jYa47r/u6CThQZ0RmK1aaVeyN1Ohx1fZZMGykKp945yeTeg/nnefVDF6n2nidzReHxymELYH6tdJ+HuW3LldYTDLYIZpWm91ZMCdVcQ4wYlS2HAXYCgD5cMdEvhYzzoUHC9a156WYUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hgcA8vFSfH1hKRV+RFWsFE/K5z7w4mitdP/+3y/QSgU=;
 b=R2VQG79p+42yepXAj2wrsglahB93Ms3ChNPKIiWDh3pCKXvWk52ueG9cEoVIjwdOGjU7WA3fvyYowjQFqQ3ZgepgWjMnxJdX9nnNUSCNrfn6edg1m/uLDJQM2vN4w19JJZasxnuKYhrOJ+3uIn31AtUcMomuaijdToLZlZlc4Gr2cNMOvMQdtb0BbMhcmi/63rPB65yDOUOydwnX5q3sKaEt8YEjPbz1Vms7MxwKlKwgpWAtJzDSzeL41OIxRQTfUG5y3pjCujr0hiFgHKc70mj8cF18//d9L51LBFuZpeBQUA+DMN07qTFpW79AhiKnFMlDmb5c718xL7kPgOwwRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:38 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:38 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, farosas@suse.de, lvivier@redhat.com,
 pbonzini@redhat.com
Subject: [PATCH 2/4] hw/cxl: Ignore QWORD writes to Background Command Status
Date: Tue, 22 Dec 2026 16:48:51 +0800
Message-ID: <20261222084853.99230-3-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222084853.99230-1-kevinhuan@nvidia.com>
References: <20261222084853.99230-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0027.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::18) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SJ0PR12MB6990:EE_
X-MS-Office365-Filtering-Correlation-Id: a21630a3-674f-4247-700b-08df600882ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261009223027099003|261021123027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: +9pmKSDYpogNPS27wPX1LeozdAWvYpl+nor1QFdiupu9bpjDMhP1oaqZ9Eu/N36u2Ytskp5BAMTTG8PC8mHHjLrkjUuPaR1buh27IktOx1asm/VZsud/CxdQW6894RsBvOlReZ6HcUOw1KEYNszZjY79GYEDWlfIOZH+wqV5SpXpLwo4ySIpgMVwOv02dE3Jq2d5sFUsQ0wXT14sNN5insKukx1bNu+c5JGFys2MOPXMCxKTFaSeQhkX4LrTJyvEWgZyxy0PbQGQ6ytmIlCuwOpcHjyhtaunjFoo3XnBnd3CU+mEVEr2D15zJL+kHVs+IDYh3m19NqtheTsRP2Un4IEgqHHIRk4axA28eiu6cSnkEGuo47Vislhb0JNfWHBv/311EEQ5QMjnl9u6SwGh3HNgQAVVtJyQKeYOWzpRE/lYrPY5G7fB5UIozGw0Fd1stwEGTDN2io/ks7AmVXokyUd5GaEj2rNM6bOjbeyoM+Upw5YcSR/Sgn5ucc1J+5Xk2wbUc+E/f+53X0qGf9iQ5IXHpelwwd2ERuj/VCnu2P2bKqMfk7O5yi/2JIozRlCeYMatkH/OTd7OjDT5Hg0K/d8PMXQIGX019fGk3jlIa9GrZmSSLFsxbc+L6oWndC7bHxIY6Rm/HzZlHtfuHDEidlRfCH8Ice66mP8yU4O43+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021123027099003)(261028144727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EoFc03A/ehftwWIIz+poU8Jx05fCwKFFP0aWI4LKL/JPI4eNTb+DWYoCAzhU?=
 =?us-ascii?Q?DXm6kaYuPQySsstvylEaBD+8VTAwX7xhStFCIKcYTFRTjABarIbOg90RWC1+?=
 =?us-ascii?Q?JkX2W8c6zswa54DzPRrzmAMCh9fUn1YyNTjzfLpP1UdJFXQkZX9QstmQMhHj?=
 =?us-ascii?Q?5+DNpG4By++cuygQrAj8fumSwEmgnuWEvqRxx8HGqFiytCCRwpyx2gMD0ugn?=
 =?us-ascii?Q?rWjZsFxmAgi7PkpKsSRQJZ9A+jBouKAjTzld8NwzcPVZZCN2VUYn60gVod7V?=
 =?us-ascii?Q?//uI5BTgPhkqpUVuHG58Ev2jlmD8tUcYjY7O7cgCF5nl0HbWP4EtOqTcJ68J?=
 =?us-ascii?Q?kWrlomsDS3rYFVgZlJxxjppw8sS+j7/jRLclHpUcE4hRjotT76psh4MM9mFn?=
 =?us-ascii?Q?yKC+yBCCeKl09tXje6lEO0K5mlXxDiE0UmkQwQJMVtSVPDxD649p6IsdQuaz?=
 =?us-ascii?Q?6n7L02fyfkJTp4J0m56tT5mX2PeXHHHaG2zTDlAl24W8nnLUuYUmlmcDhafQ?=
 =?us-ascii?Q?iAPs+dY/elsAzJLcSi11wu7yMtfUaOXt2WfqvV6v2tTiDGq2uAoH1811HqkH?=
 =?us-ascii?Q?wCmKigLttImVJFKgWSop4n3/9aeQDChN4MF9epVJmqdpgsSHCynNe96/LRSe?=
 =?us-ascii?Q?CDn9qMftZ757qKJsIhCJUBjSgBAm4/DtirjAOdqdXwl19prVsLpOe8HCocHj?=
 =?us-ascii?Q?6hW86fX5uwlP2h6K8++QwoZFI2+YzzwK0uuHU/XqfrVtcOrTAGc8zA+JiDJ+?=
 =?us-ascii?Q?s3WonWOuEH2U19i7P9+dqtKba8I6wEeYClAzXFtHKoX6v354jk3QLpSAQ7Te?=
 =?us-ascii?Q?S77mft+LWNe8cq0pjWuUgJqAFBxTy5zB8y4+xyah8Ky8NMSyL0k0yKGNZfDj?=
 =?us-ascii?Q?xwTOexvoHgDAubX0jF8p8Y1chXzOnPU3KUBwDh2e4P2LaE2Yl/kjjtJPoskR?=
 =?us-ascii?Q?UfUB9PZuZysffWRSyRp5bS9qJ284iNKVUU+fDy4BF1NDWm5YCixq/pzF2htQ?=
 =?us-ascii?Q?bmR3udGO23y/2isBNIi3TElr9UHb+WYmXp31GgwX9Y6M13xebyRR7KTRlopW?=
 =?us-ascii?Q?49KGEpgnBrna1np+ubIbaa+iNlddqLvPgQ6xo8MM+GTe782AH9AivqPCShvz?=
 =?us-ascii?Q?AAfSxH5XHBfws2TMo+CNMuat2trvlM7o9jjzT6GBuX46Q7ltSgr6839+Q984?=
 =?us-ascii?Q?9cX2Omg5gJ3I5V00oJ84Cob7w5W+q+hsw7IAgmFUofg8Uwg802BgL702FEzl?=
 =?us-ascii?Q?UBoKoozBKM4QzPNFmUUBDKuZ4OR9aVIU2H/wT3iZ9ijw94oiTzMKKsuuKlBI?=
 =?us-ascii?Q?v5F5b2qC1P9kK80ZmIcYRItjrpVnzSRU3ZjtXa/9QxUGVO1Sk7WRnMj2FyYR?=
 =?us-ascii?Q?xlm124KcwvTF72JGqfEdf97SZEGc+ToMbR3xQLUeg5f8lwGaaf4RA2AesOCT?=
 =?us-ascii?Q?FJr5m1Y8JQWYccxANDzeYZN/2CK1dXynOjeHh2Za29AoK+AoKN8lAzRov4F1?=
 =?us-ascii?Q?5ZWMIUKnHBawdPFLX870NXhiQbtS2Pw6p1M3cmmtnv6mYKZT9EfP5lbffmsB?=
 =?us-ascii?Q?pXTDlUZASqmXIiL1AmuxvC32tyDgf/gqacH9fnthd+WpHcR29Dj1654UTVUv?=
 =?us-ascii?Q?JcC9FMRVKZediHCVLeRJinhhUiDUZ0nRupxx3MQP7EUXpcFfwpyOxbs8tz1V?=
 =?us-ascii?Q?bqFepvjnd4ft4URctVP6HPrhpES5DzerQ/fl5WxRt3k5Ai/KpbQXo5cG19eX?=
 =?us-ascii?Q?naZkZn3yUA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a21630a3-674f-4247-700b-08df600882ba
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:38.0261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZWeeO4Zop6cPW+dGSz1c15X0wLNXVs6Unzj7ae0/eqYqDeBTMQr3kKhHcbBCPf74pyxbzfRQSzXkaPAkA1R9CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990
Received-SPF: pass client-ip=2a01:111:f403:c001::2;
 envelope-from=kevinhuan@nvidia.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CXL 3.1 section 8.2.8.4.7 defines the Background Command Status fields
as read-only. Section 8.2 allows naturally aligned DWORD reads of this
64-bit register.

mailbox_mem_writeq() stores the guest value in the register backing
array. A subsequent DWORD read can report a guest-written completion
percentage. A QWORD read rebuilds the register from CCI state and can
hide the write.

Use the existing Mailbox Status early return for Background Command
Status as well.

Fixes: 221d2cfbdb53 ("hw/cxl/mbox: Add support for background operations")
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-device-utils.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index 9665144..d0fc71c 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -137,7 +137,6 @@ static void mailbox_mem_writeq(uint64_t *reg_state, hwaddr offset,
     case A_CXL_DEV_MAILBOX_CMD:
         break;
     case A_CXL_DEV_BG_CMD_STS:
-        break;
     case A_CXL_DEV_MAILBOX_STS:
         /* Read only register, will get updated by the state machine */
         return;

