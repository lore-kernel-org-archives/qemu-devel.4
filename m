Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC21606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zz8Vv9o+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjdw0-0007LR-4W; Fri, 01 Jan 2027 09:48:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjdvU-0007De-5T
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:48:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjdvQ-0000dI-C6
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:48:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798814891;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Xgf+SpnOGyWUQQhIjbA9qen3K/8YZeK2/cPkMattc9M=;
 b=Zz8Vv9o+wKzslooyYokOhPpIeUOQWxB89n5AKvYuangdxcy60YhsBU4Bcxy2KqkJV4A+3m
 8yjEmJZeijLTZgXvA/67G7i6Rb00UjyFjgQV7Mbz+M/zKzToLUofeuRoPbkUS1a4ErDg8d
 SzG7WpzEkKo2KVuLzqU+LzZF4sZZc6E=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-369-Deq9kYf_OiCAFYYDtyOnKg-1; Fri,
 1 Jan 2027 14:48:07 +0000
X-MC-Unique: Deq9kYf_OiCAFYYDtyOnKg-1
X-Mimecast-MFC-AGG-ID: Deq9kYf_OiCAFYYDtyOnKg_1798814886
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DC634195608B; Fri,  1 Jan 2027 14:48:05 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4C85318005BD; Fri,  1 Jan 2027 14:48:01 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com
Subject: Re: [PATCH v2 0/4] Remove shell dependencies from QEMU build helpers
Date: Fri,  1 Jan 2027 15:48:00 +0100
Message-ID: <20270101144800.2245016-1-pbonzini@redhat.com>
In-Reply-To: <20261222172920.293147-1-eashurov@redhat.com>
References: <20261222172920.293147-1-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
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

On Tue, 22 Dec 2026 19:29:16 +0200, Elizabeth Ashurov wrote:
> This series removes shell dependencies from several QEMU build
> steps to support native Windows QGA builds.
>
> It converts three shell scripts to Python and makes the Meson
> lookup for sh conditional on user-mode builds.
>
> The existing Meson custom target for qemu-version.h is preserved
> to avoid the incremental build issue that led to the revert in
> commit b72d23197b.
>
> Additional changes needed for native Windows QGA builds will be
> handled separately.

This looks good, thanks.

Paolo

> Changes in v2:
> - Simplify Python script invocation in Meson.
> - Use strings and print() instead of binary operations.
> - Simplify line handling and error handling in hxtool.
> - Use text mode for Git output in qemu-version.
>
> Elizabeth Ashurov (4):
>   scripts: Convert make-config-poison to Python
>   scripts: Convert hxtool to Python
>   scripts: Convert qemu-version to Python
>   meson: Make the sh lookup conditional on user-mode builds
>
>  docs/devel/docs.rst           |  4 +--
>  meson.build                   | 10 +++---
>  scripts/hx-to-header.py       | 51 +++++++++++++++++++++++++++++++
>  scripts/hxtool                | 57 -----------------------------------
>  scripts/make-config-poison.py | 35 +++++++++++++++++++++
>  scripts/make-config-poison.sh | 19 ------------
>  scripts/qemu-version.py       | 36 ++++++++++++++++++++++
>  scripts/qemu-version.sh       | 25 ---------------
>  8 files changed, 129 insertions(+), 108 deletions(-)
>  create mode 100644 scripts/hx-to-header.py
>  delete mode 100755 scripts/hxtool
>  create mode 100644 scripts/make-config-poison.py
>  delete mode 100755 scripts/make-config-poison.sh
>  create mode 100644 scripts/qemu-version.py
>  delete mode 100755 scripts/qemu-version.sh
>
> -- 
> 2.55.0


