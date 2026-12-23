Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9312606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=ISRRJBVM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgDnd-00025E-Ri; Tue, 22 Dec 2026 23:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xgDnY-00024A-MA; Tue, 22 Dec 2026 23:17:57 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xgDnV-0007Jf-7p; Tue, 22 Dec 2026 23:17:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797999450; bh=tebuOUWpCs/tFFVpT1zkZknRrnZz0/K9OMyczsC7BFc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=ISRRJBVMuyDYkkgKuzkbTqeqTN/lyxtCRjhFoo/0h6I0AgrEBToarnvuIa6Mm8A4k
 d1rTjL6PSp8U7VwFFkdcndrSA9BkRsVK4XUMvrRVFEjg+pdi7N1+j2Xdl9E7YeuHdA
 pFgijCYssiaV0iDx8/irikFSWw95PWm72qtKpKKA=
Received: from blackfin.pond.sub.org (p4fd04b0d.dip0.t-ipconnect.de
 [79.208.75.13])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 6A72A2006F;
 Wed, 23 Dec 2026 05:17:30 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 5AF8721E6693; Wed, 23 Dec 2026 05:17:49 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: Markus Armbruster <armbru@redhat.com>,  qemu-devel@nongnu.org,
 qemu-block@nongnu.org,  kwolf@redhat.com,  lukasstraub2@web.de
Subject: Re: [PATCH RFC 19/23] nbd: Drop deprecated nbd-server-add,
 nbd-server-remove
In-Reply-To: <ayrFSks3r_U1lYOK@redhat.com>
References: <20261222070618.636228-1-armbru@redhat.com>
 <20261222070618.636228-20-armbru@redhat.com>
 <ayrFSks3r_U1lYOK@redhat.com>
Date: Wed, 23 Dec 2026 05:17:49 +0100
Message-ID: <87h5g4r5oy.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eric Blake <eblake@redhat.com> writes:

> On Tue, Dec 22, 2026 at 08:06:14AM +0100, Markus Armbruster wrote:
>> Iotest 140 tests automatic removal of export when the node goes away.
>> Applies only exports made with nbd-server-add.  Delete the test.
>> 
>> Iotest 205 is (FIXME partly?) redundant with 307.  Delete it.
>> 
>> FIXME iotests 147 and 194 still use nbd-server-add!
>> 
>> FIXME docs/block-replication.txt docs/system/qemu-colo.rst still use
>> nbd-server-add!
>
>> +++ b/docs/about/deprecated.rst
>> @@ -113,13 +113,6 @@ Use argument value ``null`` instead.
>>  
>>  Use arguments ``base-node`` and ``top-node`` instead.
>>  
>> -``nbd-server-add`` and ``nbd-server-remove`` (since 5.2)
>> -''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>> -
>> -Use the more generic commands ``block-export-add`` and ``block-export-del``
>> -instead.  As part of this deprecation, where ``nbd-server-add`` used a
>> -single ``bitmap``, the new ``block-export-add`` uses a list of ``bitmaps``.
>> -
>>  ``query-qmp-schema`` return value member ``values`` (since 6.2)
>>  '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>>  
>> diff --git a/docs/about/removed-features.rst b/docs/about/removed-features.rst
>> index 3a05891db2b..46edb4b6ec9 100644
>> --- a/docs/about/removed-features.rst
>> +++ b/docs/about/removed-features.rst
>> @@ -810,6 +810,13 @@ so the concept of an 'unavailable' trace event no longer exists.
>>  The ``TraceEventState`` value ``unavailable`` can thus never
>>  be reported and has been removed from the schema.
>>  
>> +``nbd-server-add`` and ``nbd-server-remove`` (removed in 8.0)
>> +'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
>> +
>> +Replaced by the more generic commands ``block-export-add`` and
>> +``block-export-del``.  Where ``nbd-server-add`` used a single
>> +``bitmap``, ``block-export-add`` uses a list of ``bitmaps``.
>
> The rest of this series provides ample demonstrations of these
> conversions. I don't know if the text would be any more helpful if we
> mapped all the fields (such as 'device=' changing to duplicated 'id='
> and 'node-name=')

Worth a try.  I would've loved such guidance in the deprecation note.

>> +
>>  Human Monitor Protocol (HMP) commands
>>  -------------------------------------
>>  
>> diff --git a/docs/block-replication.txt b/docs/block-replication.txt
>> index e1b28a6cc11..ff58fb883f6 100644
>> --- a/docs/block-replication.txt
>> +++ b/docs/block-replication.txt
>> @@ -156,6 +156,7 @@ Primary:
>>           children.0.driver=raw
>>  
>>    Run qmp command in primary qemu:
>> +.. TODO either use a proper QMP command, or use HMP
>>      { "execute": "human-monitor-command",
>>        "arguments": {
>>            "command-line": "drive_add -n buddy driver=replication,mode=primary,file.driver=nbd,file.host=xxxx,file.port=xxxx,file.export=colo1,node-name=nbd_client1"
>
> Thank you for what you've done so far. Are you wanting me to prepare
> the final few patches for the outstanding FIXMEs and repost this as a
> non-RFC series?

That would be lovely!

>> +++ b/qapi/block-export.json
>> @@ -211,49 +211,6 @@
>>              '*logical-block-size': 'size',
>>              '*serial': 'str' } }
>>  
>> -##
>> -# @NbdServerAddOptions:
>
> A long time coming!

