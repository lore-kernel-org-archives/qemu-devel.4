Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F28606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NVNoowRX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KZHO6J5I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjO8a-0002cZ-T6; Thu, 31 Dec 2026 16:56:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8Z-0002bt-6O
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8X-0005b4-DC
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 16:56:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754200;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=omnARWI29IMAojkvTNwsG12/+ci0bQWBiwbB5iMbLwk=;
 b=NVNoowRXqqzIHWpqVt07sG7FJKaw46fjnMWr9d1/ZI1cOrchomjDxeaiVaLkcuR4JtMntS
 d4vbov0RrVBJ4mSYzOIY39IdfyypgGCOGnwjJrGFTgdisL7RsSZ+gf0+ttY/OpPuVzo/Lf
 ymbqA/Q+6AYFITaG0WptX/FPrCmusxI=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-472-PVNvuq-TON-oYbsy9tp0gQ-1; Thu, 31 Dec 2026 21:56:38 +0000
X-MC-Unique: PVNvuq-TON-oYbsy9tp0gQ-1
X-Mimecast-MFC-AGG-ID: PVNvuq-TON-oYbsy9tp0gQ_1798754198
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9531f865af0so1480411685a.2
 for <qemu-devel@nongnu.org>; Thu, 31 Dec 2026 13:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1798754198; x=1799358998; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=omnARWI29IMAojkvTNwsG12/+ci0bQWBiwbB5iMbLwk=;
 b=KZHO6J5I+n5YXIM8Gnon5oBgNtbw03PQbR34BnxZas3tP1WzPpSTrNjKu5Teey/30j
 /2lcZAdBpekpQpI07C2CPKvBjA/8zI8JRCgvYDZLsoht8N+2DaiEtXS+mjtqsBAE7aft
 f2p4UbFlRp/dakb8JyiDwjq7gi+i9ACQSrvCvp48M+ghnStWVW7cqyKSjqWccQusQih0
 i9GFc1iBEHJcfy4cUkhEgW1dqZ81A9rSY9kcYVP1Lnn3PXnOpyQcoO/qK0nBFzYib+MO
 FWqYlw3TAOwtDcWcRC+BbuecS7WuEBVFy5ROyBd16y2G8WAaXno8klU+zq2euCnubFqL
 OOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754198; x=1799358998;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=omnARWI29IMAojkvTNwsG12/+ci0bQWBiwbB5iMbLwk=;
 b=F+PORJ7EGijrZzURYR7Wp2Qw+Vm1UVadGHpLaL5L5Cr59YyF5LZ+WkXsGR/ZtDaDeM
 7pTlfZDRowfigKz+EYRr9kdcBllK2+UlEORVPRnntq3BGyw6pbxYDRbzrkSvI8nQ0hG/
 gZupuo7QLzFypEtbS9M3NjqM6VeIH+hka7vE7k3ipapBHGDrFXneLsEhzn72AJrHVLd9
 0jgC4vj4bB44HpKb3bKZzo4fBXMtsIWg2cvcMIJQVKLMsXEFy05asOWH29TgFh6VnExE
 pVD7edQfCPSUYkofOy0nvG+wcZkruG7PKsGwybmiENrzZWsaFZ1owoumJhAPDG34TxYJ
 mY2A==
X-Gm-Message-State: AB4q+uFruAQeJ95LAI1srVQZwjSde86t0bcYOgttN4e5Zyxt1OhCB267
 YZ1RyPL7tUhvrPqYbfbl+xo5BCuRsQZGzeDV5BDRqmZGAkCaE3KN+UAI4Fcxh5DEOD6x50zrPtm
 wuynHJM6j9DQEIGFgKQUZdrByIrBUje+wLwErkSgdyhjQpYU5LClkMqviZhTlz2LIIJAhwkIBiE
 ksWVkUyGFzx7vV2mw62YuBL5+grAChCyB2jwyOvw==
X-Gm-Gg: AZFdTZfxH16nG1T43gcF+SIH0vDpdN12TW3Ae2/saonYgzfMBXqr9hpalZeXT3gf30z
 zcSb8dJUx7faUXnNAjspa6EftjDUueh2us0GX6ZD8upgN6/TjjduQsyYqznMblGwBHnCbgpWZfs
 zB0EALxwX5go7Ff5k1PrHhLn8dALIVcSZjt2M2vvDWKMl2Kqm38FxuT8Q1eoquoElKANzCdHfd9
 kB4J6lkNnVILW3PfZ6zHsUH+HZhdhdGx6hjMXzS9W0mHrXmSbJxbU+f6+Bz0GouGpfGzYm98yeg
 JJrFE4uYjtY7Sf55pbBVTrxniVhU5FsNuJSTZsLY2lijBs+Q5rR+aENWYC9sJUwvqkhAJO8lilY
 5qZmQ5bJWF6uPaebo2OMSV20t+m1xFe46C6rVjtue9lJ3zgWixEB1cSg=
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id
 af79cd13be357-9562ad8df52mr6816728985a.37.1798754197833; 
 Thu, 31 Dec 2026 13:56:37 -0800 (PST)
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id
 af79cd13be357-9562ad8df52mr6816725485a.37.1798754197348; 
 Thu, 31 Dec 2026 13:56:37 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95262f128dasm2885438585a.31.2026.12.31.13.56.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:36 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v3 9/9] migration: Drop VMSTATE_VALIDATE() and VMS_MUST_EXIST
Date: Thu, 31 Dec 2026 16:56:20 -0500
Message-ID: <20261231215620.2067480-10-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We have moved all users to other API, now they're never used.

Signed-off-by: Peter Xu <peterx@redhat.com>
Reviewed-by: Fabiano Rosas <farosas@suse.de>
---
 include/migration/vmstate.h | 11 -----------
 migration/savevm.c          |  5 -----
 migration/vmstate.c         | 12 ------------
 3 files changed, 28 deletions(-)

diff --git a/include/migration/vmstate.h b/include/migration/vmstate.h
index 2901877308..de7a957140 100644
--- a/include/migration/vmstate.h
+++ b/include/migration/vmstate.h
@@ -130,10 +130,6 @@ enum VMStateFlags {
      * allocated. Only valid in combination with VMS_VBUFFER. */
     VMS_MULTIPLY         = 0x200,
 
-    /* Fail loading the serialised VM state if this field is missing
-     * from the input. */
-    VMS_MUST_EXIST       = 0x1000,
-
     /* When loading serialised VM state, allocate memory for the
      * (entire) field. Only valid in combination with
      * VMS_POINTER. Note: Not all combinations with other flags are
@@ -458,13 +454,6 @@ extern const VMStateInfo vmstate_info_g_byte_array;
     .offset       = vmstate_offset_value(_state, _field, _type),     \
 }
 
-/* Validate state using a boolean predicate. */
-#define VMSTATE_VALIDATE(_name, _test) { \
-    .name         = (_name),                                         \
-    .field_exists = (_test),                                         \
-    .flags        = VMS_MUST_EXIST | VMS_NO_STATE,                   \
-}
-
 #define VMSTATE_POINTER(_field, _state, _version, _info, _type) {    \
     .name       = (stringify(_field)),                               \
     .version_id = (_version),                                        \
diff --git a/migration/savevm.c b/migration/savevm.c
index fe94ba96e4..e4f614cc86 100644
--- a/migration/savevm.c
+++ b/migration/savevm.c
@@ -622,11 +622,6 @@ static void dump_vmstate_vmsd(FILE *out_file,
         fprintf(out_file, ",\n%*s\"Fields\": [\n", indent, "");
         first = true;
         while (field->name != NULL) {
-            if (field->flags & VMS_MUST_EXIST) {
-                /* Ignore VMSTATE_VALIDATE bits; these don't get migrated */
-                field++;
-                continue;
-            }
             if (!first) {
                 fprintf(out_file, ",\n");
             }
diff --git a/migration/vmstate.c b/migration/vmstate.c
index fd9553d4ed..433713cae9 100644
--- a/migration/vmstate.c
+++ b/migration/vmstate.c
@@ -116,8 +116,6 @@ static uint64_t vmstate_n_elems(void *opaque, const VMStateField *field)
         n_elems = field->num;
     } else if (field->flags & VMS_VARRAY) {
         n_elems = vmstate_read_from_offset(&field->num_indirect, opaque);
-    } else if (field->flags & VMS_MUST_EXIST && field->flags & VMS_NO_STATE) {
-        n_elems = 0;
     } else {
         n_elems = 1;
     }
@@ -430,10 +428,6 @@ bool vmstate_load_vmsd(QEMUFile *f, const VMStateDescription *vmsd,
                     return false;
                 }
             }
-        } else if (field->flags & VMS_MUST_EXIST) {
-            error_setg(errp, "Input validation failed: %s/%s version_id: %d",
-                       vmsd->name, field->name, vmsd->version_id);
-            return false;
         }
         field++;
     }
@@ -810,12 +804,6 @@ static bool vmstate_save_vmsd_v(QEMUFile *f, const VMStateDescription *vmsd,
                     vmdesc_loop = NULL;
                 }
             }
-        } else {
-            if (field->flags & VMS_MUST_EXIST) {
-                error_report("Output state validation failed: %s/%s",
-                        vmsd->name, field->name);
-                assert(!(field->flags & VMS_MUST_EXIST));
-            }
         }
         field++;
     }
-- 
2.56.0


