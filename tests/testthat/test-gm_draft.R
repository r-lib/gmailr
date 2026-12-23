test_that("create_draft, drafts, draft and send_draft", {
  skip_if_no_token()

  my_email <- gm_default_email()

  mail <- gm_mime(To = my_email, Subject = "hello", body = "how are you doing?")

  d1 <- gm_create_draft(mail)
  all_ds <- gm_drafts()

  expect_equal(gm_id(all_ds)[[1]], gm_id(d1))

  d2 <- gm_draft(gm_id(d1))
  expect_equal(gm_id(d2), gm_id(d1))

  expect_equal(gm_to(d2), my_email)
  expect_equal(gm_subject(d2), "hello")
  expect_equal(gm_body(d2), "how are you doing?\r\n")

  m1 <- gm_send_draft(d2)
  msg1 <- gm_message(gm_id(m1))

  expect_true("SENT" %in% msg1$labelIds)
})

test_that("gmail_draft accessors retrieve fields from underlying message", {
  draft <- structure(
    list(
      id = "draft-1",
      message = structure(
        list(
          id = "msg-1",
          payload = list(
            headers = list(
              list(name = "To", value = "to@mail.com"),
              list(name = "From", value = "from@mail.com"),
              list(name = "Cc", value = "cc@mail.com"),
              list(name = "Bcc", value = "bcc@mail.com"),
              list(name = "Date", value = "Tue, 1 Jan 2026 00:00:00 +0000"),
              list(name = "Subject", value = "subject")
            ),
            body = list(data = "dGV4dCBib2R5")
          )
        ),
        class = c("gmail_message", "list")
      )
    ),
    class = "gmail_draft"
  )

  expect_equal(gm_id(draft), "draft-1")
  expect_equal(gm_to(draft), "to@mail.com")
  expect_equal(gm_from(draft), "from@mail.com")
  expect_equal(gm_cc(draft), "cc@mail.com")
  expect_equal(gm_bcc(draft), "bcc@mail.com")
  expect_equal(gm_date(draft), "Tue, 1 Jan 2026 00:00:00 +0000")
  expect_equal(gm_subject(draft), "subject")
  expect_equal(gm_body(draft), "text body")
})
