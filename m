Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87114606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=sc7+gaXs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgDqE-00031M-6w; Tue, 22 Dec 2026 23:20:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xgDq4-000308-R9; Tue, 22 Dec 2026 23:20:33 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xgDq1-0001Zm-4Q; Tue, 22 Dec 2026 23:20:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797999607; bh=wYj+t5vVrNlBTvTnAswAMaYisY6XO0FtLZwlEbQ6O6I=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=sc7+gaXsCUgBlJ8dvaX94HQWCoA8irYa3R5kdHQD9JImjmHJOKXUkw08UbsChtb71
 1xY0qn76E4F/AJolLjQqQpd2SD7zsF85VViOLC7LenDEKOPK4oVvqehD4VZt5abrsf
 o/+xO3RvdaPWQNmtl64JmdKuTaUKqFVxBKueOOMo=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id F04392006F;
 Wed, 23 Dec 2026 05:20:07 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 28D8E21E683A; Wed, 23 Dec 2026 05:20:27 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: Markus Armbruster <armbru@redhat.com>,  qemu-devel@nongnu.org,
 qemu-block@nongnu.org,  kwolf@redhat.com,  lukasstraub2@web.de
Subject: Re: [PATCH RFC 21/23] qapi/block-export: Fix block-export-add
 defaults documentation
In-Reply-To: <ayr16AvZXZPfNBXh@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-22-armbru@redhat.com>
 <ayr16AvZXZPfNBXh@redhat.com>
Date: Wed, 23 Dec 2026 05:20:27 +0100
Message-ID: <87cxqsr5kk.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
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

> On Tue, Dec 22, 2026 at 08:06:16AM +0100, Markus Armbruster wrote:
>> Argument @name is documented to default to @device.  No such argument
>> exists.  It actually defaults to @node-name.
>> 
>> @name and its documentation was shared with nbd-server-add, where it
>> did default to @device.  The removal of nbd-server-add has made the
>> mistake easier to see.
>> 
>> Argument @allocation-depth lacks default documentation.  Fix that, and
>> drop the superfluous (since 5.2).
>> 
>> Signed-off-by: Markus Armbruster <armbru@redhat.com>
>> ---
>>  qapi/block-export.json | 5 ++---
>>  block/export/export.c  | 1 -
>>  2 files changed, 2 insertions(+), 4 deletions(-)
>>
>
> Reviewed-by: Eric Blake <eblake@redhat.com>
>
>> +++ b/block/export/export.c
>> @@ -404,7 +404,6 @@ BlockExportInfoList *qmp_query_block_exports(Error **errp)
>>              .node_name      = g_strdup(bdrv_get_node_name(blk_bs(exp->blk))),
>>              .shutting_down  = !exp->user_owned,
>>          };
>> -
>>          QAPI_LIST_APPEND(tail, info);
>>      }
>
> Spurious hunk?  Doesn't hurt, but I wonder if it fits better in a
> different commit.

Yes, that's an accident.  Let's drop it.

