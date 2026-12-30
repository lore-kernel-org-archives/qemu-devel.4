Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBB7606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwctJYbf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xinVW-00016M-Bq; Wed, 30 Dec 2026 01:49:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVG-00014L-BL
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:42 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <equinoxisadev@gmail.com>)
 id 1xinVD-0005R1-Nt
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 01:49:42 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f5a104417eso55320915ad.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 22:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798613378; x=1799218178; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5xJnVC+UG3ERb4kqvYFC94KJxeYYoj1e+JWZyD+7GJ4=;
 b=mwctJYbfIElyknkaAReZMWfyA/8nWY4JNhsv5wxcgoY8iVH83rlbny9O3VRis08YjE
 PPd9jmCPz98wQguWkbuPsTnkL6X8JRp0eQqcnD4o1qwUkjOJUoz5tyVWk+h7KTZTNMfa
 NNARK46kIems1+nEVbx4MCK64jawmzmW7VnLAVViLCmOHW4hJ46IoRx8Z5mdxw2/CehT
 u3Ztt4ABtqUNdQbLwfZoEJuIzFYlnSqdUCE0CmZrKQzRTmMkvMS1RY0d2iob5ALnv5zN
 TZcfdf47HEFBHfw4CInQrYhtifMIICgO0Njs1WeuV1ErqbsV0LdjgmftrVRxLUMzzp2P
 u/iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798613378; x=1799218178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5xJnVC+UG3ERb4kqvYFC94KJxeYYoj1e+JWZyD+7GJ4=;
 b=lYFhlaT9eOZad1r/3RgYOX4vn+rlxs467J0t/46UufcAQ2UI2q9x5HBregf+Wj57Pd
 WPgX9XelDoeggBg45BLKGmYEFurzBr9E6Y3gdRxU3cnEUOhpXhKVwhbkfRHIVUn2p5gh
 KoUlBS4d4R8ILaOWb6rD0i/ra8xOt2Jw0Uwib07KFMwEgZbvSWKDe2ZeKBNIWXsnDJaY
 KNV2BH+ZG5YwdRuCQTKnHq/ReNxJ0LM1hwq/F4VmGKUgGkF1Ft82Qkj/81Uc8TVPhLnT
 d8kokIX2IwdUfp7mL4vr/CXcn5fLnD8Y60V06S1e6RZD82irVC/9/rm4KiR7GT8nZJd+
 owaA==
X-Gm-Message-State: AB4q+uEMrTCcvi7IzJv382LJCW3u9O4pntir9AhwHhYdx3uVNlGcdbKj
 1AJIc9huTnZjuhDe1DoVmzZMXCnlGUBhE/QKJTseOqwLod9jqP7uEV96OGWJAQKDg2M=
X-Gm-Gg: AZFdTZetP3o5BzP1IwDs5pJS5zaAHei3YsxDcSViWtAh8vqWP/9FnnGE7KqlZKXAY38
 bNHwVh4QLSImK7fHUdW28ExR17XDR1xHLUw1Z1JY1/i68oGUvyjRJKgCvB9vKEMyevOnpSFa24o
 JmykKR5QWcAYqwQqQMtq0rGDnHzISOEPF5FbKx7lDbv4nQnMwyQ+rX9i6O5ik8ksjOD3rnd2FSX
 8F1WYOq0Ez5OWOAmNWtqPy2DJIESXCYeS4V3Sb7+RpwL3ke/eA6QGBd50kK5j96SU+dNyoI3zma
 fZw3nAyA7EWS0Ov1AYPgB9ZT6K6ibZoF1Cro2wPwfutUc6FoFGo0memElCUW6r2UeTrUsBctGxr
 ayQ12F9zReGxHNBYlBJG/8n9X07kZqXPSB93iNgdGmDxDSyQoe1POl4TKakM5kShLePvQ5c6G4z
 z7spq9jzQZQUNFOryvcAS21AyhEO+4P10RbCd6Hewea73I6lurv4ShMm1McJTep7lr5Mv6TQYs1
 svsUWo4+34nF9y7JlCExPgqA8T5VMzzyZg1Z/BUlR9H2YIx+w7mLkmV6fz7DiB9/VD0YbLG3slS
 l8c8rFTe0BVrfw4l8A8xWMgbMRUsgwAkpWG41k9LnGiXDJCVrGEZ0FNRytZllPPy7dPzfUsm6B1
 0vYlmUM/rkp1sa8LyMNTHmtB3rfQDDw==
X-Received: by 2002:a17:903:2b0b:b0:2ef:e8c6:ebaa with SMTP id
 d9443c01a7336-2f77213c5f8mr139721515ad.12.1798613377559; 
 Tue, 29 Dec 2026 22:49:37 -0800 (PST)
Received: from omarchy ([183.82.109.90]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7c58b880fsm103366795ad.15.2026.12.29.22.49.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:49:37 -0800 (PST)
From: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
To: qemu-devel@nongnu.org
Cc: deller@gmx.de, mr_lalley@yahoo.com, pbonzini@redhat.com, fam@euphon.net,
 farosas@suse.de, lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Subject: [PATCH 01/17] docs/system/devices/scsi: document the scsi-tape device
Date: Wed, 30 Dec 2026 12:17:38 +0530
Message-ID: <133ca7f14aa5f121ee8a60356fbd589ea21048e6.1798611984.git.equinoxisadev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798611984.git.equinoxisadev@gmail.com>
References: <cover.1798611984.git.equinoxisadev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=equinoxisadev@gmail.com; helo=mail-pl1-x62d.google.com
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Craig Lalley <mr_lalley@yahoo.com>

Document the emulated scsi-tape sequential-access device, its SIMH .tap
backing image format, device properties, and usage examples with
virtio-scsi and HP-PA lsi53c895a controllers.  Register the new page
in the SCSI documentation index and MAINTAINERS.

Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
AI-used-for: docs
Signed-off-by: Vemasani Karthikeya Naidu <equinoxisadev@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
---
 MAINTAINERS                            |   1 +
 docs/system/devices/scsi/index.rst     |   1 +
 docs/system/devices/scsi/scsi-tape.rst | 163 +++++++++++++++++++++++++
 3 files changed, 165 insertions(+)
 create mode 100644 docs/system/devices/scsi/scsi-tape.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index 48f8535bd8..af4bf116d8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2458,6 +2458,7 @@ F: tests/qtest/fuzz-virtio-scsi-test.c
 F: tests/qtest/am53c974-test.c
 F: tests/qtest/fuzz-lsi53c895a-test.c
 F: tests/functional/x86_64/test_hotplug_scsi.py
+F: docs/system/devices/scsi/scsi-tape.rst
 T: git https://github.com/bonzini/qemu.git scsi-next
 
 SSI
diff --git a/docs/system/devices/scsi/index.rst b/docs/system/devices/scsi/index.rst
index 4f0929b0ca..c31ae1e519 100644
--- a/docs/system/devices/scsi/index.rst
+++ b/docs/system/devices/scsi/index.rst
@@ -8,3 +8,4 @@ storage.
    :maxdepth: 1
 
    migrate-pr.rst
+   scsi-tape.rst
diff --git a/docs/system/devices/scsi/scsi-tape.rst b/docs/system/devices/scsi/scsi-tape.rst
new file mode 100644
index 0000000000..e1ff1a2628
--- /dev/null
+++ b/docs/system/devices/scsi/scsi-tape.rst
@@ -0,0 +1,163 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+.. Copyright (c) 2026 Craig Lalley
+
+SCSI tape drive (scsi-tape)
+===========================
+
+The ``scsi-tape`` device emulates a SCSI sequential-access (tape) drive.
+It attaches to any SCSI bus, such as ``virtio-scsi-pci``, ``lsi53c895a``
+or the on-board controllers of some machines.  The tape is a host file
+in the SIMH ``.tap`` format, which is also used by SIMH and other
+emulators, so existing tape images can be used as they are.
+
+By default the drive identifies itself as an HP C1537A (DDS-3) drive with
+firmware revision L708.  Its default behaviour follows SCSI-2 in these
+points: it starts in variable-block mode; in fixed-block mode each record
+is one block, and a record of another length is reported as an incorrect
+length (ILI); EOM is reported with end of data only at or after early
+warning; and after an unload the tape is NOT READY for medium access
+until it is loaded again.  The properties below change these points
+where a guest expects otherwise.  Whatever the properties are set to, a
+fixed-block READ or WRITE of one or more blocks while the block length
+is 0 fails with ILLEGAL REQUEST, the sense key SCSI-2 (10.1.8) lists for
+this condition; the additional sense code, INVALID FIELD IN CDB, is the
+one SCSI-2 prescribes for the other invalid fixed-block request (SILI
+with the fixed bit set).  One further behaviour, listed under "Choices
+beyond SCSI-2" below, is the device's own.
+
+Image format
+------------
+
+Every data record is stored as a 32-bit little-endian length, the record
+bytes, one pad byte if the length is odd, and the length again.  A
+filemark is a single word of ``0x00000000``, an erase gap a single word
+of ``0xfffffffe``, and a word of ``0xffffffff`` or the end of the file is
+the end of the medium.  An empty file is a blank tape.
+
+After every write the drive leaves an end-of-medium word
+(``0xffffffff``) behind the data, so, as on a real tape, anything
+recorded beyond the write position is no longer reachable.  Images
+written by the drive therefore end with that word.  Programs that read
+``.tap`` files stop there, so two such images joined with ``cat`` read
+as the first image only; remove the last four bytes of the first image
+before joining them.
+
+Properties
+----------
+
+``drive``
+  The block device holding the image.  It can be left out, or point to
+  an empty drive (``-drive if=none,id=tape0``), for a drive with no tape
+  loaded.
+
+``block-size`` (default 0)
+  The block length reported in the MODE SENSE block descriptor and used
+  for fixed-block transfers.  0 is variable-block mode, in which a
+  fixed-block READ or WRITE is rejected.  The guest can change the value
+  with MODE SELECT.
+
+``capacity-mb`` (default 0)
+  The capacity of the tape in MiB of image file, including the ``.tap``
+  framing and the end-of-medium word.  0 means unlimited: the image grows
+  as it is written.  With a capacity set, writes report the early-warning
+  condition when less than 4 MiB is left, and fail with VOLUME OVERFLOW
+  when the tape is full.
+
+``join-records`` (default off)
+  In fixed-block mode, cut the blocks from the data of consecutive
+  records regardless of record boundaries, instead of reporting a record
+  of another length as an incorrect-length block.
+
+``eom-at-eod`` (default off)
+  Set the EOM bit at every end of data, not only at or after early
+  warning.
+
+``autoload-after-unload`` (default off)
+  After an unload while removal is prevented, report NOT READY only to
+  TEST UNIT READY, let the next medium-access command load the tape again,
+  and end the prevent state with the unload.
+
+``vendor``, ``product``, ``ver``
+  Override the INQUIRY identity, as for ``scsi-hd``.
+
+Supported commands
+------------------
+
+TEST UNIT READY, INQUIRY, REQUEST SENSE, READ BLOCK LIMITS, REWIND, SPACE
+(blocks and filemarks, both directions), READ(6) and WRITE(6) (fixed and
+variable blocks), WRITE FILEMARKS, ERASE, MODE SENSE(6)/(10), MODE
+SELECT(6)/(10), LOG SENSE (pages 0x00, 0x02 and 0x03), LOAD UNLOAD,
+PREVENT ALLOW MEDIUM REMOVAL, READ POSITION (short form) and LOCATE(10).
+The drive has a single partition.
+
+Choices beyond SCSI-2
+---------------------
+
+This holds whatever the properties are set to:
+
+* A reset of the drive, including a SCSI bus reset, also ends the NOT
+  READY state that follows an unload with removal prevented.  SCSI-2
+  names only a load or a new volume for that, so this departs from it.
+
+Changing tapes
+--------------
+
+The monitor's ``change`` and ``eject`` commands work on the drive::
+
+  (qemu) change tape0 /path/to/other.tap raw
+  (qemu) eject tape0
+
+The guest sees a UNIT ATTENTION after a change.  The drive can also be
+unloaded by the guest (LOAD UNLOAD).  PREVENT ALLOW MEDIUM REMOVAL only
+affects the guest's own unload requests; the monitor can always change
+the tape.  An unload requested by the guest while removal is prevented
+rewinds the tape and keeps it in the drive; medium-access commands then
+report NOT READY until the guest loads it again (LOAD UNLOAD with the
+Load bit set), the tape is changed, or the drive is reset.
+
+Examples
+--------
+
+A drive on a ``virtio-scsi`` controller::
+
+  qemu-system-x86_64 ... \
+      -device virtio-scsi-pci,id=scsi0 \
+      -drive if=none,id=tape0,file=backup.tap,format=raw \
+      -device scsi-tape,bus=scsi0.0,drive=tape0
+
+On the ``hppa`` machines with PCI (C3700, A400, B160L) the drive can be
+put on an ``lsi53c895a`` controller.  The machines create that
+controller themselves only when a disk is given with ``-drive if=scsi``;
+otherwise add one explicitly::
+
+  qemu-system-hppa -machine C3700 ... \
+      -device lsi53c895a,id=scsi1 \
+      -drive if=none,id=tape0,file=install.tap,format=raw,readonly=on \
+      -device scsi-tape,bus=scsi1.0,scsi-id=1,drive=tape0
+
+Firmware that boots from tape usually reads it in fixed-length blocks.
+Firmware that first selects its block length with MODE SELECT works
+with the default properties.  Firmware that reads fixed 512-byte blocks
+without selecting a block length needs ``block-size=512``.  Either way
+the boot tape must hold records of that block length, as a drive in
+fixed-block mode writes them; an image made of longer records can be
+read that way with ``join-records=on``.
+
+A read-only image (``readonly=on``, or a file the user cannot write) is
+reported as write-protected.  Linux guests use the drive through the
+``st`` driver (``/dev/st0``, ``/dev/nst0``) with ``mt`` and ``tar``.
+
+Limitations
+-----------
+
+* Images are sized in 512-byte sectors by the block layer.  If an image
+  that was not written by this device ends with an incomplete sector and
+  has no end-of-medium word, the zeros up to the next sector boundary
+  read as filemarks before the end of the medium is reached.
+* Migration carries the tape position and the mode state, but not the
+  data of a command whose transfer is still in progress on the
+  controller.
+* Setmarks, SPACE to end of data and multiple partitions are not
+  supported.
+* No data is compressed; the compression mode page only records the
+  setting.
-- 
2.56.1


