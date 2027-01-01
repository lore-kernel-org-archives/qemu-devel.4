Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEF9606A68E
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D8MKAg3A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFr-0000lo-DU; Fri, 01 Jan 2027 11:13:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFa-0000jk-4T
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFX-0005Ho-MT
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819981;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=qzTrDNRkLbgUK9tC6gxioKZMx67ppfbps3oV8DKDDAo=;
 b=D8MKAg3A/l7YFUpeLPk0nTe1Gx30qmgKx+nQS6HK0/R/DG6bIII/bst0fWYb8SlxO5VPGl
 e2ePNyua5JqKzSiA95iO/00V1/LE5CjdO6Xzpg2NhJzds4Mp+NKl2E/76IzYkT/RfFaSVQ
 oH6LxlO7pKv7uUBo/ERn4+V+qI2IxRE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-551--ZmwPs7YN2ml502q7jUutQ-1; Fri,
 1 Jan 2027 16:12:59 +0000
X-MC-Unique: -ZmwPs7YN2ml502q7jUutQ-1
X-Mimecast-MFC-AGG-ID: -ZmwPs7YN2ml502q7jUutQ_1798819978
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8D5EB195608E; Fri,  1 Jan 2027 16:12:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9D3993005374; Fri,  1 Jan 2027 16:12:56 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 0/5] tcg: add ternlog_vec operation
Date: Fri,  1 Jan 2027 17:12:49 +0100
Message-ID: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PowerPC VSX and x86 AVX512 contain two similar instructions,
respectively XXEVAL and VPTERNLOGQ, that compute any of the 256 Boolean
functions of three inputs.

Right now XXEVAL is implemented quite inefficiently, but the same code
needed to do it right would be needed for VPTERNLOGQ, so just do it and
place it in core TCG; then add a new operation ternlog_vec that covers it,
and that x86 can implement if AVX512VL is available, so that XXEVAL can be
translated into a single VPTERNLOGQ operation (modulo register allocation).

About half of the new code is a 256-line (1 KiB) table with the
implementation of the 256 functions.

Since I don't have an AVX512 machine, I added a fake implementation of
VPTERNLOG that uses VEX encoding, and ran qemu-ppc64 nested under
qemu-x86_64 to test VPTERNLOG generation.

Paolo

Paolo Bonzini (5):
  tests/tcg: add a test for XXEVAL
  tcg: add lowering of arbitrary ternary boolean functions
  target/ppc: use tcg_gen_gvec_ternlog for XXEVAL
  tcg: add ternlog_vec operation
  tcg/i386: implement ternlog_vec

 docs/devel/tcg-ops.rst              |   6 +
 include/tcg/tcg-op-common.h         |  11 +
 include/tcg/tcg-op-gvec-common.h    |   8 +
 include/tcg/tcg-opc.h               |   1 +
 target/ppc/helper.h                 |   1 -
 tcg/aarch64/tcg-target-has.h        |   1 +
 tcg/loongarch64/tcg-target-has.h    |   1 +
 tcg/ppc64/tcg-target-has.h          |   1 +
 tcg/riscv64/tcg-target-has.h        |   1 +
 tcg/s390x/tcg-target-has.h          |   1 +
 tcg/tcg-has.h                       |   1 +
 tcg/tcg-internal.h                  |   2 +
 tcg/x86_64/tcg-target-has.h         |   1 +
 target/ppc/int_helper.c             |  41 ---
 tcg/tcg-op-vec.c                    |  14 +
 tcg/tcg-ternlog.c                   | 546 ++++++++++++++++++++++++++++
 tcg/tcg.c                           |   2 +
 tests/tcg/ppc64/xxeval.c            | 139 +++++++
 target/ppc/translate/vsx-impl.c.inc | 215 +----------
 tcg/x86_64/tcg-target.c.inc         |  50 ++-
 tcg/meson.build                     |   1 +
 tests/tcg/ppc64/meson.build         |   1 +
 22 files changed, 786 insertions(+), 259 deletions(-)
 create mode 100644 tcg/tcg-ternlog.c
 create mode 100644 tests/tcg/ppc64/xxeval.c

-- 
2.98.0


