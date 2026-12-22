Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE12606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cCaCqX1A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfvYw-0004FZ-S3; Tue, 22 Dec 2026 03:49:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xfvYv-0004FJ-7b
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:49:37 -0500
Received: from mail-westus3azlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c107::3] helo=PH0PR06CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xfvYt-00083b-SG
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:49:36 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hx1up9J99ifotJWAsH/nYhMpMShB70PXE4v+4MOs495enRwqV08HcXXSvJMTPMTW3bJeNsEaCcuZpbKv6ZUod+TywNd6hbxBkwgLA55GMavUH2EFvScZs6ICRNcYVB4hurInfNuOpkGUjRy+UX62s8d11gmUK7wtPw3snt3FqygkjstM8xq6IEWIhvp2P550X0gtPV2EMGR/G0AsZNqnEMRIHzstcRAlieHTK+GNap7gKDK6j+0Q6Py1eZhLdF4CRgLRmq3lvhGxRWvPzdf1b0H+6LT3qbbxJE3L4I+JybIwS2d5+YBYh5CNmus3ik97bD8X0dt9KQYzMPok3wAWKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5oVEdHRc5V7vQu5LSgwOfZ7w3wC7ngio+FsUcemFIp0=;
 b=VYEfCAjUpwxClxV04QctUrNSsbQhumJon/xg0W2NulQJ33AohjJudrtkEEckdR9fSA3oBgz+nEKheRHz4XG6TqjG1egcbaOSFxOzmcm1ecAjQqAdUjMc2cpVV2GM5gr2GMI6A+sKlYeW9dlqP1RuYK5OZMnzZbqP82lwPM6+BUvFGZ2J1n+9MxSWz8EGboZWajLuIgRtcJUW06QSKEeFoM8MjVxCq2kH0bc1UKHPnjoXw76WmbkbSIdoFPLPeEDs7nxLVzArO8dvWCu+4GuNlFDh6T2uOniYzxC+PYm0Vsh2Yof8QFksAIG/LmYrbXOPbUKht4Yi1W20lkzcYdtMFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5oVEdHRc5V7vQu5LSgwOfZ7w3wC7ngio+FsUcemFIp0=;
 b=cCaCqX1AjaZubCAFmLeGgyp/39efIHkC6LFbv0t0DM5N/wBrNvdd3cTVgiEkokcuczA/9c/aLVjTcVMO9eSP8sK60Dv2n8COC+mm5RAxTPz/re6BEwYrY6eEnHtIjJicttiAf2SWUO2lVC+0KkVTpjdLdmL+5RNjLy40kPDBCsX2om625rNrSwZlcInI1/nC10uOn8fMr8T4iD41HTMSPD3raIE+gpmaZWKrjhCSNetAbQboYPFcs9gAAz8G91/WVC/ACmxSpohzUbXuGgCAnF765CikU7kUPnKJ6LM76zlepZUO0MEXznR+QCapRZQ0jLUDdKjDliWaH0ExscdYag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by SJ0PR12MB6990.namprd12.prod.outlook.com (2603:10b6:a03:449::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:49:30 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:49:30 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, farosas@suse.de, lvivier@redhat.com,
 pbonzini@redhat.com
Subject: [PATCH 1/4] hw/cxl: Ignore DWORD writes to Mailbox Capabilities
Date: Tue, 22 Dec 2026 16:48:50 +0800
Message-ID: <20261222084853.99230-2-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222084853.99230-1-kevinhuan@nvidia.com>
References: <20261222084853.99230-1-kevinhuan@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0057.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::10) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|SJ0PR12MB6990:EE_
X-MS-Office365-Filtering-Correlation-Id: f1bb7ffd-eb24-4ea3-bdeb-08df60087e24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261028144727099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ibFa9y4TiqvekbVYeqgLZAPkojk5eMUxwdSpmF5PGF1IuDbAwX7CA74rIkMdAe6vHsDwiqRACLoy3ZnayX0rPEWbW2gvGvsAM1niCx7Z+LLTRHdl74zQ0lGA4ttCykt2tIBkKa8w2movCOFdlQmahpFtFvsFVqPJ8/A7h3SauqVEHsDsrFbND2q3M60+O7d/s7PMJYqHONxJsSyReYRt4svVQtD25Q9+V/iJLJpKUfDH0JckHuxHaoAkWb1Z+h2Koa8W0kO8alYRaihfOaLx8iNwYV5nSgyg1AemPrTzB2TpiBvYgUKdppeRoWzlwUxEoSA9P9zAzFAnfIRxE0PMF6HMltcETIzay2kIDZdSBcWoPxk47az/XaTdqKhXkAFw0mKmFRqGMCohUHFQTNmKJ62U6KL559m1xMXVqVTjqI1NaBTMMPaIpRA09ObqbVtm9RqzqAoADyJq0xraw/R53TbBiQDPHPaqqa/BbfE+T/dIBRjUjq1wG62mGGj/3yI0b5wKhhDBa9dALqUNDlWB1KVxpckSJTpyfjJD3vzw3G+CACEoZLN09AACAX3jvROonXVA/XMlY3x19CaTRjAQcBLnnFIgguVVtCnVGtlvKcz/Pq67gGKZrYyLBZ9gSoNl3hUZEkZoNNRv/lrjKRF68wG6ScLWRMaJMM7FD+5FFgU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026121527099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?usp5WhlEayss83v5F8ui6LSwwd2GsLQ77fyi2ae91bUTwOBYfr7H/pOcVYlZ?=
 =?us-ascii?Q?8gylvRwLx2EyOnOHvR2LuHa0fk8JAbOQoviQUtcUFCMYEpwyVFeMTQkhHXLJ?=
 =?us-ascii?Q?jufSnhrkSHPHDKiYGih3ZkBYM61s4FLLxwJ6hjcjbnkin8B+zdD6NW8k128Y?=
 =?us-ascii?Q?u6Yg77BA5GRNBXCAjlE1bCBpw0pxCQRpSaz41wtPv+EBUECwoQow+h0FsKIc?=
 =?us-ascii?Q?nVT2N+MHljYjhnHFnMmK36SGLZF7UeNg7Ltxzgl8u/G9kVSnV5C9z21yne8n?=
 =?us-ascii?Q?Ck+TQjPaYuZOTGHJtS8EuWuuHFjviXQI3BulkDPkTzBJEX9fERZc38ywxf70?=
 =?us-ascii?Q?mvWh/y3Ty6Tr1JLC17GJc0+5u7HOZtAXKHTM9kFp5q3bgRqXtgkACqi0ug8T?=
 =?us-ascii?Q?En8kudKK5mo3JLZdFDJbWAPpCN9b1p+EKTSeoGDUQDNY+qzcZ/BjUCVB/P1N?=
 =?us-ascii?Q?q1qQVKnLCCdoeBiPnDmk4t8yvZra3r2V7NRx+DcVN3GsAUQrwtRwo1pi3qsz?=
 =?us-ascii?Q?HTa+IUxZUWfS0XCJZQEwrXq/aAtu9MWt5vs9hRqnYkYGnokwnM33Kw9RzGpJ?=
 =?us-ascii?Q?ky4tuHb8mODyy10imOWEu7SCt/SRqz05uD1PHcUQH8Z6KPIMIkYIW6dUBYe1?=
 =?us-ascii?Q?wBzQWFxqD8zOFe5mcUANzMfqzM6CMLmUo1udpKLr8EtRj2lshVznpPjMdUga?=
 =?us-ascii?Q?ASFmwFzWFgULK2MnX3YbGuM9mVOSgtoC5Dk7632zCtOxkv0jBj3SeAPaeBYx?=
 =?us-ascii?Q?nJoyGsOYDlZXI4gFjb2Wod0DTimU1eH9Jh87TYV3NeKddVKERHkTfSFyJ+uV?=
 =?us-ascii?Q?+lg3LJ6WvomxKrHXKyyqx4fwhXVjMCDWtQQKkWljAs4/fvDUxP+VgDK3yytK?=
 =?us-ascii?Q?A0RrmhPGlo8oIwcrU53r3quVZo7MnNWN0Oq7uUjcMU8tERnLu6R76oqf0lxP?=
 =?us-ascii?Q?VFi0uuewW+mjzf2JaU0ZtRi9bfU8fl9NY+hN75fyV5qAxbj5jS/+7LZ1NMSr?=
 =?us-ascii?Q?MSG21URB4uVDA+Q86vm13d9BT5kIWn1Y49hO9iDqv+KVBetktYVz7KNw4CkU?=
 =?us-ascii?Q?sb4iw3y9tiglvle8qHEcqJ/xJ+ikvy/3FBzB7U8Dgjl6r8woUgp6cRXpnaBq?=
 =?us-ascii?Q?slLLV5XevS6bM+FLOeXCCxEgbUtzooi0TOPV9yFtLYD8q2hLKTpYL6oS0SB6?=
 =?us-ascii?Q?KzsYivaLd2ecyZujLAvzbS1H3M3U0PAST33Ob0UN7AS4naY80DbQ9bZUPiue?=
 =?us-ascii?Q?qLb7YaFzs0BAdEjhy4PCvIvDILyDsaMeK3TKBWLecR1SMBTMynX413vgqkVQ?=
 =?us-ascii?Q?fi4xFgtnrIl47xa/yzbZo7uQC2QWj99DKCQ2p8g53Q7W5u/HljTs9kCaZ0i/?=
 =?us-ascii?Q?VBttGDIrKRxrjdzkf2PRBRe7MhKWQgzWn9LiX1N4/nOsdfvYji6t2bHSnbWF?=
 =?us-ascii?Q?0ZICZKHQW099ZaaqjjqAGM2QD03LJ+5gJF1qPkoTCN1/FE+3HxrRU0MvzB0r?=
 =?us-ascii?Q?tvq9jqacZHzwsdStK5WjsIP6rutfBNW3WvS3+Kxlnr6n8pr8Zz6TKT4cHl0+?=
 =?us-ascii?Q?L0EAmV8X1w+57hW4OPYGTUjbUmsUxgy5b0xqdvNOhsX0PM6tSRk27qs0y/nG?=
 =?us-ascii?Q?8k06+cxmEjPWoT+nW2ylDSVDngP+my3f4hzNDo6K7bWe839tllGj0F/We3f+?=
 =?us-ascii?Q?5wMTpxEwUbJZIoL3Fkqbeo41XLOgPgcbgMG/8+/gr4xw4Bdw8DAnU9xy/cfG?=
 =?us-ascii?Q?miY0F3OzbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1bb7ffd-eb24-4ea3-bdeb-08df60087e24
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:49:30.3241 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OzmXkiMWDWLz25LuwIRWbvMrDwjErsPGmIRMRa95sqd5PWPQEHiaCyxUl6H7lMJUXREoaRBml7dhSZVJbV4u7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6990
Received-SPF: pass client-ip=2a01:111:f403:c107::3;
 envelope-from=kevinhuan@nvidia.com;
 helo=PH0PR06CU001.outbound.protection.outlook.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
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

CXL 3.1 section 8.2.8.4.3 defines the Mailbox Capabilities fields as
read-only. The Capabilities case in mailbox_mem_writel() reaches the
common register store, so a guest can change the doorbell interrupt
capability bit and read back the new value.

Return from the Capabilities case before the store. Give Control its
own break so its writes still reach the common store.

Fixes: 464e14ac438e ("hw/cxl/device: Implement basic mailbox (8.2.8.4)")
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-device-utils.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/cxl/cxl-device-utils.c b/hw/cxl/cxl-device-utils.c
index e150d74..9665144 100644
--- a/hw/cxl/cxl-device-utils.c
+++ b/hw/cxl/cxl-device-utils.c
@@ -116,10 +116,10 @@ static void mailbox_mem_writel(uint32_t *reg_state, hwaddr offset,
 {
     switch (offset) {
     case A_CXL_DEV_MAILBOX_CTRL:
-        /* fallthrough */
+        break;
     case A_CXL_DEV_MAILBOX_CAP:
         /* RO register */
-        break;
+        return;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "%s Unexpected 32-bit access to 0x%" PRIx64 " (WI)\n",

