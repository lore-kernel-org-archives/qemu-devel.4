Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293C5606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e5WwD9Zg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ityVuoxY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8N-0002Y2-VW; Thu, 31 Dec 2026 16:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8M-0002XU-G6
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8J-0003Bw-Mu
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754185;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=g04GLU+iWAZ57h5vZGoOLGv+/NRCQm+D2GAkBM44Nx8=;
 b=e5WwD9ZgUK7usWY+btKaugFTPehhGjF1UQZE3yNFAokoVRWHyIFXptrr4xSmowKSVc33Z/
 WC0R9qoqUuZAXFUYrrODS65pVpL8b0FFtfOg/Dx3GJzdDPjzzwG+sG3YgLkAYDpz0WhvVp
 ztHI4yOMZ0E5hjoJes/HMt9mcDGLLw8=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-307-xK2FDTMDMMmvj5-aaxno6w-1; Thu, 31 Dec 2026 21:56:23 +0000
X-MC-Unique: xK2FDTMDMMmvj5-aaxno6w-1
X-Mimecast-MFC-AGG-ID: xK2FDTMDMMmvj5-aaxno6w_1798754183
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92594a5759cso102051456d6.3
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754183; x=1799358983; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=g04GLU+iWAZ57h5vZGoOLGv+/NRCQm+D2GAkBM44Nx8=;
 b=ityVuoxYql5zfRt+gP5g38GGYusDlMePrLqomcAyJWbzDkgN5K/Hb0rheXboIYVHjx
 rSUxrPt2ly0gnYgxzDsUna3MaFcHvDn0LyYfxGBqYwNtkZ1wy2hcvwc4wNXg0rn9MxAY
 26sqlWJBXyI8tnNUl5cnmkkf5OoGtQm9NCyVhDY+UvbrG8+bhZjWgKOBwLAUpE/QLpT9
 cj5B6bSuZFtYU7tKVK/qa2KY4AR50J63b0O7/DOuSUXg5aneYkw5sjAj/zmW/GkzoXmH
 5FXArPyqlL/2QbmSbDWC488mQMJV3WETFk7kKSYPp9ZswOPfVFZhssYzRaBY+xSNjq/r
 JBDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754183; x=1799358983;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g04GLU+iWAZ57h5vZGoOLGv+/NRCQm+D2GAkBM44Nx8=;
 b=2bz7jw5anEKLI9DoviY8DwRC4rOidERqlOF8wWgqp3wmd7EXkrtts1rx9qpRJgj+bN
 GMqtSUtq6O0NMqQyW6fi1k1XQBeEKCuRtXDpy8ErdLhRrSYyGQlsy9J1UJkMkoJ9sVKL
 i+wr+PO7iVWmM9m8NEetBo1UMORGzw4zT+zg9lyoYSBRFQpZaEwN6caTs+2AezBPivPG
 muXyOQcEEAsPsKAaNTsx9RCcCEPyRKeoPOB21Q39bJ7TwsRVQlMQLmcI7QpP2a7hvGI+
 IaNZ9hmuJWa6O/8GdH+1trG51JAxLZcJxx/ok5QTQrsH1b+sr147UOKrWKg+4o/44gOo
 BYBw==
X-Gm-Message-State: AB4q+uGQf8aihhBxg3RJ7MxejxHv3S0fVE1jspmerIyKA87gpHzonpiK
 K5/9j/Z0E5dQ78aA7PGlt1/ggGaUoO0CVa1KYSRpUNcfZNK0KZqtx9ash6CHD0kpfEfpUECZ+3+
 beJi2nQ8iOGkkqU6fRYmSw7f+ba38dFWjTiIQMkb2YqZzxK3gJ75PborcZ6xxT7Wb0MxkWb/es6
 ArrPdMn5RpQGUu5k2jJjYmuhBZ4zPaHo9uMDOI8Q==
X-Gm-Gg: AZFdTZdt9S7/OHg3glBjbtOKiPWiru96sx8jwNwfSLw3V41lXBLktPZii79qDldzqhq
 2g6z14eOHinWNkVrsfE2Kq4u3yXlmkhT6YJHYFjAleoS3dtR8qUZBOgwVlmRl6aElJJEjTcfyRR
 N7NaX4cd/Ktpme2qWR1uHVJCiTSolcAMeFrEVJts5j3+QDlOqzggDzbLYmJdgoXU/kFU9+Si6PU
 ET2WymZ471y7Jt62Y6lCRw4YYPBgep0kY74Kot93h7FK9Kjdjcyr/F9G30TZWPd9ppttaCkI62D
 5/veNrNnbNwOlqZ7wAjLlWf5XZPoTFrPwmnvcGdBRsCE0E6L1EIuwt3mRPljjf/gRSjnUMPnsfn
 eDg8/At3uLyr4MXm4MQmbhqFRVQSlmQNqHKe8L6mi+I6923WpyIQKeHs=
X-Received: by 2002:a05:622a:3c7:b0:560:6fd1:f75d with SMTP id
 d75a77b69052e-5608f3d460fmr541932241cf.8.1798754182917; 
 Thu, 31 Dec 2026 13:56:22 -0800 (PST)
X-Received: by 2002:a05:622a:3c7:b0:560:6fd1:f75d with SMTP id
 d75a77b69052e-5608f3d460fmr541931921cf.8.1798754182201; 
 Thu, 31 Dec 2026 13:56:22 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92660890250sm179982936d6.7.2026.12.31.13.56.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:21 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v3 0/9] migration: Remove VMSTATE_VALIDATE() and VMS_MUST_EXIST
Date: Thu, 31 Dec 2026 16:56:11 -0500
Message-ID: <20261231215620.2067480-1-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CI: https://gitlab.com/peterx/qemu/-/pipelines/3269544966

v3:
- Added tags, rebase
- Patch "arm/machine: Convert cpu_post_load() to take Error**"
  - Record all error registers like before [Eric]
- Patch "arm/machine: Move all VMSTATE_VALIDATE() usages into post_load"
  - Remove "valid", add a comment [PeterM]

v2:
- Patch "hw/gpio/zaurus: Move VMSTATE_VALIDATE() check into
  post_load_errp()":
  - Unwrap vmstate_scoop_validate() [PeterM]
- Patch "rust: Replace vmstate_validate with post_load"
  - Replaced by three patches from Zhao's v1 at the beginning as dependency
    https://lore.kernel.org/r/20261124095814.437738-1-zhao1.liu@intel.com
- Patch "arm/machine: Move all VMSTATE_VALIDATE() usages into post_load"
  - Move all checks into the cpu_post_load() [PeterM]
  - Added one more dependency patch to make cpu_post_load() take errp
- Patch "hpet: Move VMSTATE_VALIDATE() check into post_load"
  - NOTE: I didn't touch this patch, assuming what we check doesn't really
    matter.. I kept it to make it still aligned with Rust change.

Peter Maydell reported an unwanted assertion on source QEMU due to a failed
check in VMSTATE_VALIDATE():

https://lore.kernel.org/r/20261119165546.3050013-1-peter.maydell@linaro.org

I decided to look at this in a slightly broader range, because I always
thought hijacking field_exists() is very error prone and hard to follow,
and VMSTATE_VALIDATE() is the only user of it (VMS_MUST_EXIST).  Meanwhile
it is the only VMSTATE_*() macro that does not carry a real entity of data
stream, so it's not really a FIELD, but some checker we added adhoc inline
into the VMSD fields.  It might be confusing to anyone new reading VMSD
code, including myself when reading it first time.

Instead of updating the source behavior, let's directly wipe that code out.
I think it's not making a lot of sense doing device state check in save(),
because those sanity check should be done in emulation code, not after
seding all RAM, which is extremely awkward.  post_load() OTOH still makes
some sense to sanity check fields, so I moved all VALIDATE there.

Any comment welcomed, thanks.

Peter Xu (6):
  pcie/aer: Remove the usage of VMSTATE_VALIDATE()
  hw/gpio/zaurus: Move VMSTATE_VALIDATE() check into post_load_errp()
  hpet: Move VMSTATE_VALIDATE() check into post_load
  arm/machine: Convert cpu_post_load() to take Error**
  arm/machine: Move all VMSTATE_VALIDATE() usages into post_load
  migration: Drop VMSTATE_VALIDATE() and VMS_MUST_EXIST

Zhao Liu (3):
  rust/migration: Allow usize as the length of a varray
  rust/hpet: Move vmstate_validate!() check into post_load
  rust/migration: Remove vmstate_validate!() macro and test

 include/migration/vmstate.h       |  11 ---
 hw/gpio/zaurus.c                  |  24 +++--
 hw/pci/pcie_aer.c                 |  40 +++++++-
 hw/timer/hpet.c                   |  18 ++--
 migration/savevm.c                |   5 -
 migration/vmstate.c               |  12 ---
 target/arm/machine.c              | 151 +++++++++++++++---------------
 rust/hw/timer/hpet/src/device.rs  |  45 ++++-----
 rust/migration/src/prelude.rs     |   1 -
 rust/migration/src/vmstate.rs     |  33 +++----
 rust/tests/tests/vmstate_tests.rs |  72 +++++---------
 11 files changed, 189 insertions(+), 223 deletions(-)

-- 
2.56.0


