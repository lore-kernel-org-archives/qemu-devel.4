Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25680606A338
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=U5Qdx3y4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg2C3-0007xA-FY; Tue, 22 Dec 2026 10:54:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xg2C2-0007wa-5K; Tue, 22 Dec 2026 10:54:26 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xg2C0-0003Uf-Gx; Tue, 22 Dec 2026 10:54:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797954843; bh=hLgF2HZDo3+eBB746jKljJyTK+VrIJAJD3bI1gKuSeU=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=U5Qdx3y45+rREDQbTy/a3J9GVGhnYLWBT9jW4BqK2MOBGVorEriCNvNKscAwtqZ8d
 emPCavlYhInR9xFKGWL7NWkYLSmNLOKI8l6APQwdVYyl5f8Ch3XBJ0J9x7QX0p/Cyl
 qPe//ZKYPGhqKfcpQEVxIqQtTh2f8+MmDmqKqNZs=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 7164D21718;
 Tue, 22 Dec 2026 16:54:03 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 7B8BA21E683A; Tue, 22 Dec 2026 16:54:22 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: qemu-devel@nongnu.org,  qemu-block@nongnu.org,  kwolf@redhat.com,
 lukasstraub2@web.de
Subject: Re: [PATCH RFC 07/23] qapi/block-export: Wean doc comments off
 nbd-server-add
In-Reply-To: <ayqXrCE9TLEeviox@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-8-armbru@redhat.com>
 <ayqXaSlDzcxztzhm@redhat.com> <ayqXrCE9TLEeviox@redhat.com>
Date: Tue, 22 Dec 2026 16:54:22 +0100
Message-ID: <87y09hs441.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eric Blake <eblake@redhat.com> writes:

> On Tue, Dec 22, 2026 at 09:30:20AM -0600, Eric Blake wrote:
>> On Tue, Dec 22, 2026 at 08:06:02AM +0100, Markus Armbruster wrote:
>> > QMP command nbd-server-add is deprecated.  Belatedly update doc
>> > comments to refer to its replacement block-export-add instead.
>> > 
>> > Signed-off-by: Markus Armbruster <armbru@redhat.com>
>> > ---
>> >  qapi/block-export.json | 4 ++--
>> >  1 file changed, 2 insertions(+), 2 deletions(-)
>> 
>> Reviewed-by: Eric Blake <eblake@redhat.com>
>
> On second thought,
>
>>  # @nbd-server-stop:
>>  #     Stop QEMU's embedded NBD server, and unregister all devices
>> -#     previously added via `nbd-server-add`.
>> +#     previously added via `block-export-add`.
>>  #
>
> Is it possible to block-export-add a device to something _other_ than
> an active NBD server (for example, using block-export-add to expose a
> FUSE device), at which point, stopping the NBD server only unregisters
> the block-export-add devices that were added for NBD, rather than all
> such devices? Not sure of the best way to capture that, maybe:
>
> ...and unregister all NBD devices previously added via `block-export-add`

Much better.  Thank you!

