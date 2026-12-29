Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583110;
	b=KcCqd2WedOs7Rr12b4nfUXGZBLl7LYUPIdZ7FxtpBVQqgqRhJm7iPw1z057IRn6YxNCv
	 h3yNpIBSssyxPLHJotD1P55uJCmSJCgalqS69UueAPobP13p4zmf3KlQ5tUJGJqSycGn9
	 Kj9kDvtT7u/AD3bO1sfpPYWKe6GO9Yjvr3o+ZxpL9LnvfI/l0AczcvEuv04cK25Pqzl6E
	 L+ybYE/iemC2tV8wGlh2c64AGm+pb9vjHekYLCp7/g2tmOgSZC4UcCZLrQpCBP0vJJZD+
	 T/DYiGbt7YQepZgtDBaSwEqUp95Vonj4dMjG5tGknrqvA4qE/HtOVGKlvb10HUjlKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fAImuY7R8k9U1yfa0fzd2fDDamCLeZcv1Rxkqx+LuCI=;
	b=j/xsehZ/EOZrEcG823iCwAzpAA9GDr3EG/sm6nS/id3CkaEHaYWrkGWJunMyhgC3axcy
	 G3DafmGJ+miWJdAg5yTsBuDGZxzKjTdL8FbzMIRQRmSxho37LWuAT0OhbYdm88R5ILfTe
	 1tAR12cHBJ+PwObTx97wWzB3x2ij30kFxCnB1C6n24nnvjsyG/CeQypnz/2rW94e9Ui6M
	 60GQFCaT/c4js3PldXcPEK1knbzwqtvSSWixjKytmMphSZgDgjBfo6Lf+VcVq5j+RszY9
	 2xRM+vsH9faFsC9AhhU0Lf9xJ4sHD+SJg0f4ijXAo+NDVzcbQqVuIHq1o4S7S5GTHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li7DPPPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A77E7606A31F;
	Tue, 29 Dec 2026 22:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=li7DPPPv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B64AF1F000D9;
	Tue, 29 Dec 2026 22:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583110;
	bh=fAImuY7R8k9U1yfa0fzd2fDDamCLeZcv1Rxkqx+LuCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=li7DPPPvPf45OhNNr8THXfcT4xXYF6cA2dp9e1iBmQUkblhSrKmmkaW8teI5IwjfX
	 aivI9Ua5ykmwTfYDyLQfeyGgxF/P0qlYhbU01XJszr/1hsWLoicb+hXb9seylscKUH
	 Wl+aqqXnmBfZIOFCbnQ/rBp4m+YwrRdnRJ54FDMawfECANyttN70JrvyNS8uhheXyy
	 lhh6eEIFQT1Wnet7Pq2Wh6NgQWDMJsVeSQi2XwIDh/ePehV6nEczIh4Cpap4xLzTc4
	 HyCOCDjAUcZYhufZQJRy5RhxGFIWAqEJeYrEpAsNx2kHvIUiBP3PbsGL5Up44zd3s2
	 azk13bFzh0qtA==
Date: Wed, 30 Dec 2026 00:25:06 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mingyu Liu <Edwardliu0214@outlook.com>
Cc: David Howells <dhowells@redhat.com>, keyrings@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Guicai Ma <maguicai@kylinos.cn>
Subject: Re: [PATCH v4 2/2] keys: Add KUnit coverage for KEYCTL_MOVE keep
 guard
Message-ID: <azQzQuslvzx6EQVY@kernel.org>
References: <ME0P300MB061815853C12C1296917B8EDAA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
 <ME0P300MB06182735DBDF8B2BE3FBD4A3AA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ME0P300MB06182735DBDF8B2BE3FBD4A3AA21A@ME0P300MB0618.AUSP300.PROD.OUTLOOK.COM>

On Mon, Dec 28, 2026 at 10:41:07PM -0500, Mingyu Liu wrote:
> Add keyring KUnit tests that exercise successful key_move(), rejection
> of moving a protected key out of a protected source keyring, and the
> same-keyring no-op path. Also check that a move is still allowed when
> only the key or only the source keyring is protected.
> 
> Keep the test-only infrastructure separate from the KEYCTL_MOVE fix so
> the fix can be backported without pulling in the KUnit module.
> 
> Signed-off-by: Mingyu Liu <Edwardliu0214@outlook.com>
> ---
>  security/keys/Kconfig        |  13 +++
>  security/keys/Makefile       |   1 +
>  security/keys/keyring_test.c | 167 +++++++++++++++++++++++++++++++++++
>  3 files changed, 181 insertions(+)
>  create mode 100644 security/keys/keyring_test.c
> 
> diff --git a/security/keys/Kconfig b/security/keys/Kconfig
> index 3f64d60d0..f5b960c69 100644
> --- a/security/keys/Kconfig
> +++ b/security/keys/Kconfig
> @@ -127,4 +127,17 @@ config KEY_NOTIFICATIONS
>  	  This makes use of pipes to handle the notification buffer and
>  	  provides KEYCTL_WATCH_KEY to enable/disable watches.
>  
> +config KEYS_KUNIT_TEST
> +	tristate "KUnit tests for keyrings" if !KUNIT_ALL_TESTS
> +	depends on KUNIT
> +	default KUNIT_ALL_TESTS
> +	help
> +	  Build KUnit tests for keyring operations.
> +	  These tests exercise keyring link and move behavior, including
> +	  protection of KEY_FLAG_KEEP entries.
> +	  They are intended for KUnit runs on developer kernels and are not
> +	  needed for normal systems.
> +
> +	  If you are unsure how to answer this question, answer N.
> +
>  endif # KEYS
> diff --git a/security/keys/Makefile b/security/keys/Makefile
> index 5f40807f0..fa583a4ea 100644
> --- a/security/keys/Makefile
> +++ b/security/keys/Makefile
> @@ -23,6 +23,7 @@ obj-$(CONFIG_SYSCTL) += sysctl.o
>  obj-$(CONFIG_PERSISTENT_KEYRINGS) += persistent.o
>  obj-$(CONFIG_KEY_DH_OPERATIONS) += dh.o
>  obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
> +obj-$(CONFIG_KEYS_KUNIT_TEST) += keyring_test.o
>  
>  #
>  # Key types
> diff --git a/security/keys/keyring_test.c b/security/keys/keyring_test.c
> new file mode 100644
> index 000000000..308a6c2d1
> --- /dev/null
> +++ b/security/keys/keyring_test.c
> @@ -0,0 +1,167 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * KUnit tests for keyring operations.
> + */
> +
> +#include <keys/user-type.h>
> +#include <kunit/test.h>
> +#include <linux/cred.h>
> +#include <linux/err.h>
> +#include <linux/key.h>
> +#include <linux/key-type.h>
> +#include <linux/keyctl.h>
> +#include <linux/module.h>
> +#include <linux/uidgid.h>
> +
> +static void keyring_test_key_put(void *data)
> +{
> +	key_put(data);
> +}
> +
> +static struct key *test_keyring_alloc(struct kunit *test, const char *desc,
> +				      unsigned long flags)
> +{
> +	struct key *keyring;
> +
> +	keyring = keyring_alloc(desc, GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
> +				current_cred(), KEY_POS_ALL | KEY_USR_ALL,
> +				KEY_ALLOC_NOT_IN_QUOTA | flags, NULL, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, keyring);
> +	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test,
> +							keyring_test_key_put,
> +							keyring), 0);
> +
> +	return keyring;
> +}
> +
> +static struct key *test_user_key_alloc(struct kunit *test, const char *desc,
> +				       struct key *keyring,
> +				       unsigned long flags)
> +{
> +	static const char payload[] = "payload";
> +	struct key *key;
> +	int ret;
> +
> +	key = key_alloc(&key_type_user, desc, GLOBAL_ROOT_UID, GLOBAL_ROOT_GID,
> +			current_cred(), KEY_POS_ALL | KEY_USR_ALL,
> +			KEY_ALLOC_NOT_IN_QUOTA | flags, NULL);
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, key);
> +	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test,
> +							keyring_test_key_put,
> +							key), 0);
> +
> +	ret = key_instantiate_and_link(key, payload, sizeof(payload),
> +				       keyring, NULL);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	return key;
> +}
> +
> +static void keyring_move_user_key(struct kunit *test)
> +{
> +	struct key *from, *to, *key;
> +	int ret;
> +
> +	from = test_keyring_alloc(test, "move-from", 0);
> +	to = test_keyring_alloc(test, "move-to", 0);
> +	key = test_user_key_alloc(test, "move-key", from, 0);
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	ret = key_move(key, to, from, 0);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +}
> +
> +static void keyring_move_keep_key_fails(struct kunit *test)
> +{
> +	struct key *from, *to, *key;
> +	int ret;
> +
> +	from = test_keyring_alloc(test, "keep-from", KEY_ALLOC_SET_KEEP);
> +	to = test_keyring_alloc(test, "keep-to", 0);
> +	key = test_user_key_alloc(test, "keep-key", from, 0);
> +
> +	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
> +	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, -EPERM);
> +
> +	ret = key_move(key, to, from, 0);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
> +}
> +
> +static void keyring_move_unprotected_key(struct kunit *test)
> +{
> +	struct key *from, *to, *key;
> +	int ret;
> +
> +	from = test_keyring_alloc(test, "keep-ring-from", KEY_ALLOC_SET_KEEP);
> +	to = test_keyring_alloc(test, "keep-ring-to", 0);
> +
> +	/* Instantiating into a protected keyring would protect the key too. */
> +	key = test_user_key_alloc(test, "keep-ring-key", NULL, 0);
> +	ret = key_link(from, key);
> +	KUNIT_ASSERT_EQ(test, ret, 0);
> +
> +	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
> +	KUNIT_ASSERT_FALSE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
> +}
> +
> +static void keyring_move_from_unprotected_keyring(struct kunit *test)
> +{
> +	struct key *from, *to, *key;
> +	int ret;
> +
> +	from = test_keyring_alloc(test, "keep-key-from", 0);
> +	to = test_keyring_alloc(test, "keep-key-to", 0);
> +	key = test_user_key_alloc(test, "keep-key-key", from,
> +				  KEY_ALLOC_SET_KEEP);
> +
> +	KUNIT_ASSERT_FALSE(test, test_bit(KEY_FLAG_KEEP, &from->flags));
> +	KUNIT_ASSERT_TRUE(test, test_bit(KEY_FLAG_KEEP, &key->flags));
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +
> +	ret = key_move(key, from, to, 0);
> +	KUNIT_EXPECT_EQ(test, ret, -ENOENT);
> +}
> +
> +static void keyring_move_keep_same_keyring(struct kunit *test)
> +{
> +	struct key *keyring, *key;
> +	int ret;
> +
> +	keyring = test_keyring_alloc(test, "keep-same", KEY_ALLOC_SET_KEEP);
> +	key = test_user_key_alloc(test, "keep-same-key", keyring, 0);
> +
> +	ret = key_move(key, keyring, keyring, 0);
> +	KUNIT_EXPECT_EQ(test, ret, 0);
> +}
> +
> +static struct kunit_case keyring_test_cases[] = {
> +	KUNIT_CASE(keyring_move_user_key),
> +	KUNIT_CASE(keyring_move_keep_key_fails),
> +	KUNIT_CASE(keyring_move_unprotected_key),
> +	KUNIT_CASE(keyring_move_from_unprotected_keyring),
> +	KUNIT_CASE(keyring_move_keep_same_keyring),
> +	{}
> +};
> +
> +static struct kunit_suite keyring_test_suite = {
> +	.name = "keyring",
> +	.test_cases = keyring_test_cases,
> +};
> +
> +kunit_test_suite(keyring_test_suite);
> +
> +MODULE_DESCRIPTION("KUnit tests for keyring operations");
> +MODULE_LICENSE("GPL");
> -- 
> 2.43.0
> 

NAK for the kunit.

I neither like unit tests nor want to maintain them.

Br, Jarkko
