Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC15606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma674Rod;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZzlhqeOZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgInr-0002N6-IA; Wed, 23 Dec 2026 04:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInp-0002MW-OF
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xgInn-0001Bt-UM
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 04:38:33 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BN7pKuq3637584
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzV
 Agj901F4=; b=Ma674RodTg4zhR+Edyg85sUI4UcHozA+J1lK+L29udwgDTMrdB0
 w7yvU03VLqNccmyT1Wi+XeBr7Dat7Z8l421fV6j6ACWOCaKzJHiHdPdAaBdGSK3p
 GriNaql1obsUNlB2V2Vs1yGbqXOmvpckEg+/wWNmLWjl9kY1rUSkeVaQ0K7Nu7A+
 Ag5XmuXMRkS3Lqa1Po2AXePuyZLzR96MfndPN6zOh/Sl/pAiLAYkAGr8++7oupJj
 /Sj3EQyjASX5rirb3fBF7jh7Mf9M5H66oK19rvA0/nF6L/VZQwIeooY8LfuzZAlh
 q/DiAOjVmynJOit9fz2FxSrWq9KzRmUevWw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp1s2f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 09:38:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-953c4593a2dso79214685a.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 01:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798018709; x=1798623509; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzVAgj901F4=;
 b=ZzlhqeOZCbsU8WYFTvX4+QCbP812PlBEq+cUTgeLsd9TaqXdwr6pwQoOD9OTqjDKmr
 yFZhZ+qUS1km7L3hy8Qw0QvkZn2hfAvlXfL5H9dEtL05KVugUVDFXSCiSlplqAH4Uvqa
 PGy4++8VBBV8KQ6lPo2wMu5PDteaajolIfYn+9NgMha2AoGn/KNEGE5qVnReMYosG2NZ
 vmPLV1Dk54cOylDF8txTDT+R9nQ7h138d/eByQoQBQNzI02QEIrsOi8OAisk+FLi1MJj
 Ee8/TjedKSwBsQst9SFkOrMPNQwFlY2T7xO0P6Mif4YIPb0qTa5JVQ7YoO1vJyY0rp7X
 pFXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798018709; x=1798623509;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n6p141aqEqTtyjliVjg82a+8De7LWGFdIzVAgj901F4=;
 b=lFPmkW0YtnB5LYv2PeM7s2A56tVh6RHbIkW7Zx/U7tWyPOmqAzDcTCxdt2dzylupO+
 lDY4vLhY8nvhRzXTjfPARpUpTwihhZrkVK8VGugvZdH58FRF8HPTfoF2omWRFoHLkAxE
 iMaHoZ3/AO6qNLlcOToSUas8hMVS+24gFaVAnJoqzLKWwUvWDDuGf6Mivo8iQ0U9wyjk
 M0WJy+S6spIyaakcBA2vegwigwJLS/1zfu6bg7IhTB5S12ZWwbg5Iz7Lw2i8QEMRr66M
 JL5G2pV6fzg7aa/QfaztuL5J1WUGjh/CPr9mEj7B14RJ/afkNhFPPX8eaoaaAhLjxsZm
 ikOg==
X-Gm-Message-State: AB4q+uELQokDAVV5PXww6UT1MX85+njTxZoDgedSh1bngS3EYNRnHA+v
 5kHwv0hlwq3FC59LjtIW4DYRYdqzoguGzaXKGvcLrVxkUTt9vyt6OvDqUTNwsCJrP0JeJ0O6IRp
 7dYBYPVap0v1uyMZz/xeWCZecfn56P4oR4LJA6l9ln+WYY2qiEpgvSrkYSD7qyz/BNQ==
X-Gm-Gg: AZFdTZc1TW34BXYr79eOtl9H3cu5XEUbxWGdRnFb+zCZgJkLu6Ipz07jdsFVeg1P+hr
 ryPxwSXfik/blJtiRE9uQa7yVCOdz7bwPU9b+ywvKIGmI7fcWm4P+BAFL/McCwODg3OmzgMAZXp
 7qairm2uAZrkpT9Pj/Bm9Vj34gvILFa6L+g2NgvhSyjyy87BNzTQTYTuZuliAKhOkovLPIiCOCq
 Gj21WIeTYbau49ppbNXD6NCa9YbFQPTn7pxP9PbHINlZ3b13x9QTLlB93JjccMmweR82eVuMfqW
 DsA1EkDdP5/9UtJYTBls2G4wlzwsKBOQAH6cCU7O9uCmTD9Whn/Y98Ewi0DTUmcBZbvVQedHmZK
 YvBoO/po+Unm9rTeUxCWI2qmmA3LeZDTIu+q5kfMPrO6S9k23mLXDxxwEBASjRZWU+BOq1LPTa5
 SVbxZ3lTrufG/slmwBxms=
X-Received: by 2002:a05:620a:448f:b0:949:710e:2ccc with SMTP id
 af79cd13be357-9562cab59e5mr845370485a.77.1798018709420; 
 Wed, 23 Dec 2026 01:38:29 -0800 (PST)
X-Received: by 2002:a05:620a:448f:b0:949:710e:2ccc with SMTP id
 af79cd13be357-9562cab59e5mr845367385a.77.1798018709001; 
 Wed, 23 Dec 2026 01:38:29 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm1005054985a.6.2026.12.23.01.38.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 01:38:28 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH 00/12] target/riscv: Gitlab pack 3.0
Date: Wed, 23 Dec 2026 06:38:11 -0300
Message-ID: <20261223093824.55556-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b9696 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=GPwsDnq4qJsZJZeEpKEA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Xmb2pAhSxMi-kZlpdRdsG892-Fj4ajle
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXz1U2tpUlOFRV
 DwlZuopzNVLPOjNimjjIov1kTJFpvavOsLiZqj7CG1/sZH1i8ulHfTzuB5vazwUIZTVqW4YWdn4
 vj2tZDJMFAteBTpjoxJbD9DYDmQr78Y=
X-Proofpoint-ORIG-GUID: Xmb2pAhSxMi-kZlpdRdsG892-Fj4ajle
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX6lN7sHgY3FCe
 D6DsPgrdY97tYO0AFMxxVYXD24yX8lLW0BlipGMwC4rTR8h5mXmVA38b9WnE8nKbF+ledGG3a32
 k/17bqqqfXOTT/+5qRaz9AsuaXa0zVJZzjjjIXFRHT84VLeQSlZY2ScHp9srCVCVJIxFyULMFUH
 yKLMClCse+g+hjdgeVESfaGhXNqXqXDaFe1h2BBhmunNCZSeUYaH1uoopZY+lJbJSSwf2f9/Pd0
 UxG/GgAiGIzkcHTNWCV+EUgfBWq2lnKfGTPyP+GostzKLKEE88U9/sLpQcEPzratNXOW05Gct42
 bu9Qic3papYDnHrnNiAaIwN3dcEQwuQTOPsIHnhMUBFRiXqEJ4fTKszBIilRsQGtNxsV+bN/h15
 Vx2gCNPOxhyOoHx7T9yjra/b8U5TMPUciJSsdeDjt/qxRpNiWwnzuZArUKne7p+Dtnox2zCyyZa
 PJDy/5FJn4zRROFCcQA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here are more Gitlab fixes.

I added this patch from the mailing list:

"target/riscv: fix VS-mode sireg access to a counter exception"

Because it is related to another bug I was addressing.  As long as this
patch is applied before this series it is ok.

Also, following the discussions in our last risc-v call, I'm not adding
TCG tests for every single change.  If I judged the fix to be simple
enough and the associated Gitlab reproducer works, I skipped adding the
test.  For some of the bugs the Gitlab reproducer didn't work and I had
to come up with something else (either by hand or AI assisted).  In that
case might as well add the TCG test ...

Patches based on master.

Daniel Henrique Barboza (11):
  target/riscv: fix mcyclecfg/minstretcfg read masks
  target/riscv: fix counter delegation/config rmw functions
  target/riscv: check mstateen/hstateen CTR before acessing (v)sireg*
  target/riscv/tcg: add csrind_xiselect_check() helper
  target/riscv, trans_privileged.c.inc: save opcode in trans_sctrclr()
  target/riscv: remove mstateen0.P1P13 from rv64 write mask
  target/riscv: fix sstatus r/w mask
  target/riscv: rewrite vsstatus read/write callbacks
  target/riscv: fix bit shuffling in rmw_vsip64()
  target/riscv: fix mstateen0/hstateen0/mstateen rv32 masks
  target/riscv/tcg/op_helper.c: fix wfi VU-mode + mstatus.TW exception

Juliet Mathis (1):
  target/riscv: fix VS-mode sireg access to a counter exception

 target/riscv/cpu_bits.h                       |   4 +-
 target/riscv/tcg/csr.c                        | 231 +++++++++++++-----
 .../tcg/insn_trans/trans_privileged.c.inc     |   1 +
 target/riscv/tcg/op_helper.c                  |  10 +-
 tests/tcg/riscv32/system/meson.build          |   5 +
 tests/tcg/riscv32/test-mstateenh-hstateenh.S  |  74 ++++++
 tests/tcg/riscv64/system/meson.build          |  15 ++
 tests/tcg/riscv64/test-ctr-sireg-stateen.S    | 170 +++++++++++++
 tests/tcg/riscv64/test-sctrclr-stateen.S      | 100 ++++++++
 tests/tcg/riscv64/test-vsstatus.S             | 152 ++++++++++++
 10 files changed, 697 insertions(+), 65 deletions(-)
 create mode 100644 tests/tcg/riscv32/test-mstateenh-hstateenh.S
 create mode 100644 tests/tcg/riscv64/test-ctr-sireg-stateen.S
 create mode 100644 tests/tcg/riscv64/test-sctrclr-stateen.S
 create mode 100644 tests/tcg/riscv64/test-vsstatus.S

-- 
2.43.0


