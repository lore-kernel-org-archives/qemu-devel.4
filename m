Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B56B606A335
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX5FXswV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVK-00014H-M2; Wed, 30 Dec 2026 01:49:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVE-00011s-0w
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:40 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVB-0004p1-A8
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:38 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f738ca2b60so36745185ad.2
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613374; x=1799218174; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EZHZ0VAytQywXziIzfuJ1MUxfBfcd+V6ZoinCwyH0iE=;
 b=fX5FXswVs1+9yZevykKIgv/jR3bxzGe44TEAaLS8YnbiqKqx4tCtPgRbwZrAnXfDZm
 mXic4GQU+UeFSWbuCXD9Twf6N9yGpdX4DfjB6U0Ib+YTaVdJD96s4sRSK5ZQlTXu5f2J
 tB6SfgDxDgd6xWW5KB05DWi04/LJVUJ2rQ0zsZG9uuh6Nx4e0oOVnF3CWvS1wjDTNv8w
 Plawmlc6hFe0r/kF5rK+2UhwC2IsdHa0NdyFeCOTSFQGAsRfUlG1mRElKXzChH0TqeMt
 tayipzMHrQLGAtwdovM6kT1JLPykrUGViH75JtzlZLwjWxPcLP0KxZEnMNnMgBSZUHjs
 vYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613374; x=1799218174;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EZHZ0VAytQywXziIzfuJ1MUxfBfcd+V6ZoinCwyH0iE=;
 b=r9fIcM5Ei9NLrWbm4WvVX6nm8fNXqz0Vj6OhxVZqyp8nABZMw9uwApbkYEY5HUq4zM
 XOjkt9FvR8+21OGhFC4wLP4RS+vFS2wyiozZVq7/Jy2I9rr6nSLtbvuaacjqDI38lvP4
 D1ZSKwcv7pt8HjJ4y0Aegtrh0GEAg7if2sQGqfXVNjCta6qMd3FOF+LMQ+jminvVOuTk
 vSaYD5W41FKCS8PWK/S9HUNiykqwRikKVUYxB3Bk4w7iIH4KjHZpRwI0wUJC7NpaGzHv
 rb7SEAPMAg/SeiGEy2hvb0YnEDniceEHySQ+iCHh7+N8rseAEUY5r4Ql9D2lvzhKsBTo
 j1YA==
X-Gm-Message-State: AB4q+uHoX5EoNiqkLqO7D/4AjWCcC7cVswDrILnUlFk2Hyo0KT6+ab7E
 ghRH8eC9rr0GIdDwom1F1HH/Moy+mvqT3wg+5FzIYEDJpGPGaVhDdfpDSuRqW2lh5nQ=
X-Gm-Gg: AZFdTZelFE70ubiXEwHrexVuYh4JT8ko55b5wxHnUfrs6e9oe/cK80lFYv997tFvp0q
 ElBKtqeTX6ks50mCdfRtnSxPfGZ784eWfigVfcDE8f4m+Nb5Rw5unHh2r/YAsJa+JKdVWTtgIhB
 CfweFvLpyqMTt/U8H/S77AhW2NaqgeC4+kkLQ2skwzlUQsB7eRUCENOOIbmX91VYX2NO+Yzxyl+
 RmlweMpMfmfNnh43G/wLeLcj68wcVhXc/tOXvVARyFynqI1TN6iKVp7KjWRZbUxOaK3bwt4VuIA
 fXhVGbr+ZBJGRel/tLfc0+RLATc8Vbb/80R1GskXwWrXBi4eY08N12FwN8WiTB7lwtKM8XZADHK
 HLvie04Pix4fQDqff0hyTyic0yauZeyGvZrCFIkZI+nuS9Panu2et7/TJ9I6Vf6+ZekZAlt0pIo
 HcdgLPO9z1ETNqeD192DdcQQVHoDVyLolhnM5LhTJpnLfL5fGYsGDlthW+0XF2ZsRp+k43U93zI
 p9zYrDoAGIt4WJ5zdDpYQyUB3n2vy6ufGAkw2z0FOyyxczSH1nbRjnWDHQmsxBfN53Y61EeBMkW
 hhAUHfG8pqpywVhQfvUr90AzhHkm2c+o6G0ObDGliLCHwkUdU1PBV/1mkBjiPiAGU7ltV/yEJqd
 9olgJsZcv
X-Received: by 2002:a17:902:f651:b0:2f5:63ca:fd97 with SMTP id
 d9443c01a7336-2f7723f230cmr195157735ad.68.1798613373880; 
 Tue, 29 Dec 2026 22:49:33 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:33 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 00/17] hw/scsi: add emulated SCSI tape drive (SIMH .tap
 backend)
Date: Wed, 30 Dec 2026 12:17:37 +0530
Message-ID: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU currently lacks an emulated sequential access SCSI tape drive,
which forces users running older systems such as HP-UX on PA-RISC to
rely on physical tape hardware or other setups. Adding a
tape device backed by the SIMH .tap image format allows guests to
read, write, and position virtual tapes using standard host files,
while keeping compatibility with existing .tap archives used by other
emulators without conversion

Initially Craig Lalley has implemented this tape device with the help
of LLMs which is given to me by Helge Deller and I have reviewed
and checked the code for any obvious bugs (discovered a write/EOM
error-handling issue which was subsequently fixed) and implementation
issues and have split the code into 17 patches. All 17 patches pass
checkpatch, and and all 11 virtio-scsi qtests (5 existing and 6 new scsi-tape tests)

Craig Lalley (16):
  docs/system/devices/scsi: document the scsi-tape device
  hw/scsi: add scsi-tape device skeleton and basic commands
  hw/scsi/scsi-tape: implement SIMH .tap parsing and variable-block
    READ(6)
  hw/scsi/scsi-tape: implement fixed-block READ(6) and record joining
  hw/scsi/scsi-tape: implement SPACE and REWIND
  hw/scsi/scsi-tape: implement WRITE(6) with EOM and error handling
  hw/scsi/scsi-tape: implement WRITE FILEMARKS
  hw/scsi/scsi-tape: implement ERASE
  hw/scsi/scsi-tape: implement MODE SENSE
  hw/scsi/scsi-tape: implement MODE SELECT
  hw/scsi/scsi-tape: implement LOG SENSE
  hw/scsi/scsi-tape: implement READ POSITION and LOCATE(10)
  hw/scsi/scsi-tape: implement removable medium, LOAD/UNLOAD and
    PREVENT/ALLOW
  hw/scsi/scsi-tape: implement VMState migration support
  tests/qtest/virtio-scsi: prepare helpers for scsi-tape testing
  tests/qtest/virtio-scsi: add scsi-tape functionality tests

Vemasani Karthikeya Naidu (1):
  tests/qtest/virtio-scsi: add scsi-tape EOM and I/O error tests

 MAINTAINERS                            |    1 +
 docs/system/devices/scsi/index.rst     |    1 +
 docs/system/devices/scsi/scsi-tape.rst |  163 ++
 hw/scsi/Kconfig                        |    5 +
 hw/scsi/meson.build                    |    1 +
 hw/scsi/scsi-tape.c                    | 2081 ++++++++++++++++++++++++
 hw/scsi/trace-events                   |    6 +
 tests/qtest/virtio-scsi-test.c         |  682 +++++++-
 8 files changed, 2936 insertions(+), 4 deletions(-)
 create mode 100644 docs/system/devices/scsi/scsi-tape.rst
 create mode 100644 hw/scsi/scsi-tape.c

-- 
2.56.1


