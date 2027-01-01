Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF514606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ei69NULE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjhvM-0000pZ-V9; Fri, 01 Jan 2027 14:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhur-0000dN-AH; Fri, 01 Jan 2027 14:03:54 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xjhup-0004Ko-P1; Fri, 01 Jan 2027 14:03:53 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701J0RQa3297929; Fri, 1 Jan 2027 19:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=CTqO7SLfzxc7bpzvk
 juK27wSHuORu2CWIiy5EIDsHdE=; b=ei69NULE9nvbmuLinbt88CTyYdBc+GEzn
 dJyC5kAQC5aq34aYAIazeWFS7w2y3gRJXPzT7kddPqQeUq7hNc0cHezbLqeegQWK
 rQOYZSwAtbBUiGTgOizsJlaKvNNz8c/fHz6qzoU7vO/ynQaiJY8KJlfIwhoVwle9
 Z0urL+xv+/EHjPbQ0hkw1ZdcEVeGbS7Y0Y65wV8sMKC4NpOuTREV0xLANsig5Bde
 RAM4DY5R0qQAoF3McWoLUoqqsd91RA9Dzt915qpxKM/BwXs3ZvAb2zM5vxIhxHF/
 Zx/x9xyxKEsBaW9LcPaULy4Ud6BSnT0bsfUuLoKM80lHx4BQvifyQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt40edpnn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 701InkNw2986475; Fri, 1 Jan 2027 19:03:49 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jw595fp4k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 01 Jan 2027 19:03:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 701J3mnI30343610
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 1 Jan 2027 19:03:48 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 49AC75805A;
 Fri,  1 Jan 2027 19:03:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6D3F65803F;
 Fri,  1 Jan 2027 19:03:45 +0000 (GMT)
Received: from Mac.com (unknown [9.43.59.224])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  1 Jan 2027 19:03:44 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-stable@nongnu.org,
 Fabiano Rosas <farosas@suse.de>
Subject: [PULL 01/18] target/ppc: Register the 745's HID0 and HID1 once
Date: Sat,  2 Jan 2027 00:33:23 +0530
Message-ID: <20270101190322.26493-21-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20270101190322.26493-20-harshpb@linux.ibm.com>
References: <20270101190322.26493-20-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX2051IJKtZNm2
 U8WuoWaDqHLrI3nFZz1T1l4H9HEchuv4aGYEkwePw2xLSfW2JWvwXrSBWi15zojBzXKuOtmdCe7
 2Ajd0Oxz4D5YxR7+tut4W29V3yVMGgg=
X-Proofpoint-ORIG-GUID: jkRTLZO4ci2Kh_0fMMBlhdDEuxul1J4R
X-Proofpoint-GUID: jkRTLZO4ci2Kh_0fMMBlhdDEuxul1J4R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NSBTYWx0ZWRfX+r/tk5p/C37N
 Ly+G2TwvSQdWp1KROfodgmLOHBi36NjeeqeYCcLbUY3Q+p2sdyoNf3VcMmlTPkzyaKQSp6aZVTp
 fthHRwdDYiyKJvXojQ2rLtxwXeLoRKAajTdmU0Ldwxs7jZsvRrbuCC/qGO449CEXQcscozMQqM+
 G42hW2AlLMT3zZ0MR1vmVgiwiD2xwRu16P7Il0KO+SLBy1mIjcpk2Db3nShvbCY3sm5OhNOPF/P
 nwN59c0WKtrllgbpUNyLC4inmO8rNOupTjcDW1TZgf4fxG2i3ypPIS2RkOUUZOdod14gorS+iyo
 x0PgDzSTSpmeClSDaHTzJI+cUeMW0fKPVXGcC/ecZH1pgqnMbPpy4rrQM+ySm61s37jRRMZ0jeS
 A5sG6wuxffGhAPkevKMujNtgy/KhO2/OwFYz+XVjX9EjjbStwORXufGorJv4rS0m5CLRYYjAOHc
 NCrGfP4C/Rph/fXy6EQ==
X-Authority-Analysis: v=2.4 cv=bufZl0ai c=1 sm=1 tr=0 ts=6b37f895 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=YY_-XKmoFe4A:10 a=f7IdgyKtn90A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=L9C5IM_eAAAA:8 a=69wJf7TsAAAA:8 a=VnNF1IyMAAAA:8 a=hbZjyp0bQ1_JRPJ2lMMA:9
 a=d8_PwHeUR2dB5DzxAQPm:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 bulkscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010075
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Showta Ishizaki <zakinko@snowrabbit.org>

init_proc_745(), which the 755 shares, calls register_7xx_sprs() and
then register_745_sprs().  Since HID0 and HID1 moved into
register_7xx_sprs(), both functions register them the same way, and
_spr_register() asserts that no SPR is registered twice, so the 745 and
the 755 cannot be created at all:

  $ qemu-system-ppc -M none -cpu 745
  Assertion failed: (spr->name == NULL), function _spr_register,
  file helper_regs.c, line 419.

Leave the two to register_7xx_sprs().

Fixes: 0301b39c78c8 ("target/ppc: cpu_init: Deduplicate 7xx SPR registration")
Cc: qemu-stable@nongnu.org
Reviewed-by: Fabiano Rosas <farosas@suse.de>
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <179336730662.79983.8981663569075755166.745-hid-v2@snowrabbit.org>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 target/ppc/cpu_init.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index fcf39e2ede..3d7ef91e3f 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -87,16 +87,6 @@ static void register_745_sprs(CPUPPCState *env)
                  0x00000000);
 
     /* Hardware implementation registers */
-    spr_register(env, SPR_HID0, "HID0",
-                 SPR_NOACCESS, SPR_NOACCESS,
-                 &spr_read_generic, &spr_write_generic,
-                 0x00000000);
-
-    spr_register(env, SPR_HID1, "HID1",
-                 SPR_NOACCESS, SPR_NOACCESS,
-                 &spr_read_generic, &spr_write_generic,
-                 0x00000000);
-
     spr_register(env, SPR_HID2, "HID2",
                  SPR_NOACCESS, SPR_NOACCESS,
                  &spr_read_generic, &spr_write_generic,
-- 
2.52.0


