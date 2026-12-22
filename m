Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA4460A3801
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=ZsuJkEFr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg63T-0002if-7N; Tue, 22 Dec 2026 15:01:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xg63O-0002i8-25; Tue, 22 Dec 2026 15:01:46 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xg63L-0004D1-DN; Tue, 22 Dec 2026 15:01:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=aChshvmWMxiJ0wqmf8+CWZqO//d5PmqFw3Pf3yRuuwQ=; b=ZsuJkEFrFJg1B4IGqCXn1bVyvo
 P1Lv16+3V4PteQ0kX1qN6m2t+YDiS8UYJsHYs2s3KsGCudrj97RP9yXo+i6oMtMxx93TZYDZwk9dR
 ynKy7T0DTyOjpgc1/v2T3x/BiFe48rJFKUNCC8RhdkVe1JKTZAcJYh9OMHPbOg4vnLKMnxOI3DHIK
 GdwFoSERaS5kHOAJI5YEVBTP8ne7oiG81lPaPJT9w+a8PNI6S3fXHjP3xTQ0OfSu70MP1/aS8IX1u
 dIBAjidD5j2XTDaN/YCq/RRO9OJoAghfHf9oqYvZCLg0WWlLqFbUm9M5noFnXEl66y5ru5WKz7LIw
 8Jz6Uv1ZFfkcLaM8LZBlQ7TnGGpQQYCY2oNO0MwxMYZDySY9xxDAzR7Vf5mqEy0zz130vQwPvOCz3
 zCEJm73vxP1jtEKazUaiSwT6QbOmVtmk+daNQ+C/V2g1vDI066D2vsjDmlFRmSlo+Yzual54ZRcJO
 kLIcuCgqE4JeibqiAS8Pvr3tdjpznXvaHwEiK6CMxus7XtXG2T3LtvR2Gogxwy+acttaPdv8P+MHk
 oNgl7C383eqoIVMJdJt/WXteK4g4qCsiEltWm0gril4W41RUs2Vt8HR3/5WhuXO6IdMn3Lbx7ThZr
 sjI3SW+zHqOp7ynjCf41IUluxGukHbXzeQOnA66cY=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, qemu-stable@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2 0/7] 9pfs: fix TOCTUA on concurrent FID-type assignments
Date: Tue, 22 Dec 2026 21:01:40 +0100
Message-ID: <6057135.DvuYhMxLoT@weasel>
In-Reply-To: <cover.1796153898.git.qemu_oss@crudebyte.com>
References: <cover.1796153898.git.qemu_oss@crudebyte.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 1 December 2026 20:38:18 CET Christian Schoenebeck wrote:
> This series fixes the following issue:
> https://gitlab.com/qemu-project/qemu/-/issues/4664
> (see patch 1 for a more compact issue description)
> 
> The actual fix is only one patch:
> 
>   - Patch 1: fix TOCTUA issue by introducing an intermediate, early
>     P9_FID_PENDING state
> 
> The rest of the patches are test case changes required for covering the
> fixed issue:
> 
>   - Patch 2: splits the test virtio device's qvirtqueue_kick() into
>     two functions (qvirtqueue_enqueue() and qvirtqueue_notify()).
> 
>   - Patch 3: adds new test virtio device function
> qvirtqueue_wait_next_used() which allows to wait for the next element made
> available the device, independent of order of appearance.
> 
>   - Patch 4: allows 9p test client to schedule several 9p requests
>     simultaniously.
> 
>   - Patch 5: moves strct P9Hdr from .c to .h file.
> 
>   - Patch 6: allows 9p test client to retrieve the next 9p server response,
>     independent of order of arrival.
> 
>   - Patch 7: finally provides the 9p test case guarding the issue fixed by
>     patch 1.
> 
> Note: originally I started implementing the test as (non-deterministic)
> race-test, but then realized, due to the way the fix applies behaviour, the
> test actually degrades to a perfect deterministic 9p protocol check.
> 
>   v2: no changes; just resent this series with proper email threading.

Queued on 9p.next:
https://github.com/cschoenebeck/qemu/commits/9p.next

Thanks!

/Christian



