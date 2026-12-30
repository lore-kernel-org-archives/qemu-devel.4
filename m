Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C949E606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HEjUCv+0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0iO-0002f7-2q; Wed, 30 Dec 2026 15:56:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aliwehab@gmail.com>)
 id 1xj0iM-0002eB-0y
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:56:06 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aliwehab@gmail.com>)
 id 1xj0iK-0005Qa-7y
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:56:05 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so4839636f8f.0
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 12:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798664162; x=1799268962; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7v/zfrzDAS1n6BReHgqciGEUy7qhYO43IYbupUrD2zs=;
 b=HEjUCv+0nVCVOMhWfH7HIRsCezury6F9D3L93pF3qwBOku7flAmMkeWGofvlXZ1jV2
 wL9T4sQpfuLJndoovcDswJeSXUSLK9WJH5+CinUi56/ctiNUxQxxxYNg5PVHeqFMgGJT
 3L95ia6uWY2h0Ok6iUHIcjprpoBF9zoO4zZmrqFt54NLjqolqZhfBDZ6pzdiVrFtZfvK
 AXFs9pihgKOzIOo3c1GxTGFcsc//H5nSDDEn6azT5jL2BK1cQD8x56h8qu1oTnMYaOWO
 Dt7pvWtIwqnqySxJSez76NsqQvIJJJSbNpemjt2Ul5zoO9IGekxfuLEtL3b8QmztOZIA
 bBgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798664162; x=1799268962;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7v/zfrzDAS1n6BReHgqciGEUy7qhYO43IYbupUrD2zs=;
 b=yZixQXqlWjpq1LxHo6ixdPl2cCHFt0EHZii7MUMiS0vqtymF6zU7BZf3fY7qI2RfLJ
 9E41scoSxbEIFcLvZ5jOKo+qkDjWsAb0v60w4DF3bU0dhKtOkh1Jp13o0lyr7w1hrPO6
 wf9YYciF3Hy4WTQ9ovczDVJtjazImBmPiAyOl19yC7lTDs0S4VbKf+m+WP+ZIZRKIMNp
 GePE2rV3/vkVtxc/89dYaTDqzs0Cysnj0boCYSEF+5wdyFyGJbB04T4LEUEEB+QHejfX
 MWg9aOqsbbC74r259FRESg+GtI+PuwJ90OnQ2ns22P/I5qcu++mu8ie99k6wuDnjKYHx
 a8EQ==
X-Gm-Message-State: AB4q+uG+BQ6yxwrWcfQjiqZobuEb6hQpJOcr+yBuIAlE0NeWpMHFn67F
 fsAo2cAE53bcDYdU/I7PXnJ6BnJboE8+rIqt29hFuyeiaogGDOmB9vss1OQbDJmt0WVXpw==
X-Gm-Gg: AZFdTZdmtMtErlGIZpPwGXX/1wUyhJy8z9CQwkyevkjzOg3BU9ZUJkTX/jFe7K+1Ai7
 vrX+mXboGjWbBQHBfTMnLq+j996BmcW9vasUK+wsfk7IuqkA+jzRgfUSEfo3r30Tg//7MOO+lS4
 UYnJgJmOgKIw43HxrKQ38ti2jlqebO+HcPEBBX1m/l2xdYHJ1jMMG6Pdds8rhSiN2i3oUMi3DG3
 cDDeLM4526QZl04/ZD1gyvOSD1+VBVNNhuEpVlkjCLll+TqZej5Tus4syzAhuF5xgQwX/8QFUOi
 brSQ93ThWks29HKMSfjRKjcGZzqeGKESj9Yr3GT5ES8MUGaDV0xFzNI6orFBcXw46y6S8Zds7Va
 oPh8+ERdy8UVEy9Ceklmdv2y8Z77dGk5mS5gTkxCruLNNscKDWl9w15RTRa0iIqpKv9dEjCFGHj
 x8nw9Z4VRZpjXGqu4yc7MRBS2bl8AFOUcvS7xAC0QlLnHImdLxL3xiiZr09jPkOhSDji+Lfr+Hr
 7A9FkXXHvRm5JSkkMcSMUWaBwSUdJr5LyToEWVSdIsJjWsSTu3Z1Hdsc3rnZHz4+9OKZ8gY6luJ
 wbvlaUcYQxG+SM52N2OIr82ZgdfdYTLHzTx3Btz2b7XGdSd/w5cCNVAf
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id
 ffacd0b85a97d-4f154936057mr28573290f8f.37.1798664162236; 
 Wed, 30 Dec 2026 12:56:02 -0800 (PST)
Received: from kf-build.Proxmox ([185.158.23.207])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13c5eb94asm45097832f8f.43.2026.12.30.12.56.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:56:01 -0800 (PST)
From: Ali Abdul Wahhab <aliwehab@gmail.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, lukasstraub2@web.de, peterx@redhat.com, farosas@suse.de,
 qemu-stable@nongnu.org
Subject: [PATCH v2] hw/isa/lpc_ich9: make the RCRB remap in post_load
 idempotent
Date: Wed, 30 Dec 2026 20:55:58 +0000
Message-ID: <20261230205558.40079-1-aliwehab@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=aliwehab@gmail.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ich9_lpc_post_load() calls ich9_lpc_rcba_update(lpc, 0), i.e. it
assumes the root complex register block (rcrb_mem) is not mapped
when device state is loaded.  That holds for a normal incoming
migration, but not for COLO: at every checkpoint the secondary loads
the device state again (qemu_load_device_state() from
colo_incoming_process_checkpoint()) into a machine that has been
running, so rcrb_mem is still mapped and adding it again trips

  memory_region_add_subregion_common: Assertion `!subregion->container'

and the secondary aborts at the first checkpoint on every q35 guest.
The i440fx machine has no RCRB and is not affected.

Decide whether to unmap from the state of the region itself instead of
from a caller-supplied old RCBA value.  This also lets the config write
and reset paths drop their rcba_old bookkeeping; their behaviour does
not change, since the region is mapped exactly when the old RCBA had
the enable bit set.

Reproducer: start a q35 guest and a q35 secondary with
"-incoming defer", enable x-colo on both, migrate-incoming on the
secondary, migrate on the primary; the secondary aborts as soon as the
first checkpoint is loaded.

Signed-off-by: Ali Abdul Wahhab <aliwehab@gmail.com>
---
v2: no code change; v1 was mangled by the mail client, resent with git send-email.

 hw/isa/lpc_ich9.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b513..ae5aaee 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -515,11 +515,17 @@ ich9_lpc_pmbase_sci_update(ICH9LPCState *lpc)
 }
 
 /* config:RCBA */
-static void ich9_lpc_rcba_update(ICH9LPCState *lpc, uint32_t rcba_old)
+static void ich9_lpc_rcba_update(ICH9LPCState *lpc)
 {
     uint32_t rcba = pci_get_long(lpc->d.config + ICH9_LPC_RCBA);
 
-    if (rcba_old & ICH9_LPC_RCBA_EN) {
+    /*
+     * Look at the region itself, not at the old RCBA value: on incoming
+     * migration the config space is overwritten before post_load runs, and
+     * with COLO the state is loaded again into a running secondary whose
+     * RCRB is already mapped.
+     */
+    if (memory_region_is_mapped(&lpc->rcrb_mem)) {
         memory_region_del_subregion(get_system_memory(), &lpc->rcrb_mem);
     }
     if (rcba & ICH9_LPC_RCBA_EN) {
@@ -558,7 +564,7 @@ static int ich9_lpc_post_load(void *opaque, int version_id)
     ICH9LPCState *lpc = opaque;
 
     ich9_lpc_pmbase_sci_update(lpc);
-    ich9_lpc_rcba_update(lpc, 0 /* disabled ICH9_LPC_RCBA_EN */);
+    ich9_lpc_rcba_update(lpc);
     ich9_lpc_pmcon_update(lpc);
     return 0;
 }
@@ -567,7 +573,6 @@ static void ich9_lpc_config_write(PCIDevice *d,
                                   uint32_t addr, uint32_t val, int len)
 {
     ICH9LPCState *lpc = ICH9_LPC_DEVICE(d);
-    uint32_t rcba_old = pci_get_long(d->config + ICH9_LPC_RCBA);
 
     pci_default_write_config(d, addr, val, len);
     if (ranges_overlap(addr, len, ICH9_LPC_PMBASE, 4) ||
@@ -575,7 +580,7 @@ static void ich9_lpc_config_write(PCIDevice *d,
         ich9_lpc_pmbase_sci_update(lpc);
     }
     if (ranges_overlap(addr, len, ICH9_LPC_RCBA, 4)) {
-        ich9_lpc_rcba_update(lpc, rcba_old);
+        ich9_lpc_rcba_update(lpc);
     }
     if (ranges_overlap(addr, len, ICH9_LPC_PIRQA_ROUT, 4)) {
         pci_bus_fire_intx_routing_notifier(pci_get_bus(&lpc->d));
@@ -592,7 +597,6 @@ static void ich9_lpc_reset(DeviceState *qdev)
 {
     PCIDevice *d = PCI_DEVICE(qdev);
     ICH9LPCState *lpc = ICH9_LPC_DEVICE(d);
-    uint32_t rcba_old = pci_get_long(d->config + ICH9_LPC_RCBA);
     int i;
 
     for (i = 0; i < 4; i++) {
@@ -611,7 +615,7 @@ static void ich9_lpc_reset(DeviceState *qdev)
     ich9_cc_reset(lpc);
 
     ich9_lpc_pmbase_sci_update(lpc);
-    ich9_lpc_rcba_update(lpc, rcba_old);
+    ich9_lpc_rcba_update(lpc);
 
     lpc->sci_level = 0;
     lpc->rst_cnt = 0;
-- 
2.47.3


